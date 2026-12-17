pragma SPARK_Mode (Off);

with Ada.Directories;
with Ada.Exceptions;
with Ada.Finalization;
with Ada.IO_Exceptions;
with Ada.Real_Time;
with Ada.Unchecked_Deallocation;
with System.Multiprocessors;
with Bwg_Parser; use Bwg_Parser;

package body Bwg_Batch_Pool is

   use type Ada.Real_Time.Time;

   Join_Poll_Step_Ms : constant := 2;
   Join_Timeout_Sec  : constant := 30;

   type Preset_Access   is access Bwg_Preset;
   type Schedule_Access is access Gnaural_Schedule;

   procedure Free_Preset is new Ada.Unchecked_Deallocation (Bwg_Preset, Preset_Access);
   procedure Free_Schedule is new Ada.Unchecked_Deallocation (Gnaural_Schedule, Schedule_Access);
   procedure Free_Worker is new Ada.Unchecked_Deallocation (Batch_Worker, Batch_Worker_Access);
   procedure Free_Workers is new Ada.Unchecked_Deallocation (Worker_Array, Worker_Array_Access);
   procedure Free_Run is new Ada.Unchecked_Deallocation (Batch_Run, Batch_Run_Access);

   --  Binary mutex protecting concurrent Create_Path calls without executing
   --  file I/O inside any protected operation.
   protected Dir_Mutex is
      entry Acquire;
      procedure Release;
   private
      Locked : Boolean := False;
   end Dir_Mutex;

   protected body Dir_Mutex is
      entry Acquire when not Locked is
      begin
         Locked := True;
      end Acquire;

      procedure Release is
      begin
         Locked := False;
      end Release;
   end Dir_Mutex;

   --  RAII scope guard guaranteeing Dir_Mutex.Release on any scope exit.
   type Dir_Lock_Guard is new Ada.Finalization.Limited_Controlled with record
      Held : Boolean := False;
   end record;

   overriding procedure Finalize (G : in out Dir_Lock_Guard);

   overriding procedure Finalize (G : in out Dir_Lock_Guard) is
   begin
      if G.Held then
         G.Held := False;
         Dir_Mutex.Release;
      end if;
   end Finalize;

   procedure Acquire_Dir_Lock (G : in out Dir_Lock_Guard) is
   begin
      Dir_Mutex.Acquire;
      G.Held := True;
   end Acquire_Dir_Lock;

   procedure Ensure_Dir_Exists (Dir : String; Ok : out Boolean) is
   begin
      Ok := False;
      if Dir'Length = 0 then
         Ok := True;
         return;
      end if;

      declare
         Guard : Dir_Lock_Guard;
      begin
         Acquire_Dir_Lock (Guard);
         if not Ada.Directories.Exists (Dir) then
            Ada.Directories.Create_Path (Dir);
         end if;
         Ok := True;
      exception
         when Ada.IO_Exceptions.Name_Error
            | Ada.IO_Exceptions.Use_Error
            | Ada.IO_Exceptions.Status_Error =>
            begin
               Ok := Ada.Directories.Exists (Dir);
            exception
               when Ada.IO_Exceptions.Name_Error
                  | Ada.IO_Exceptions.Use_Error
                  | Ada.IO_Exceptions.Status_Error =>
                  Ok := False;
            end;
      end;
   end Ensure_Dir_Exists;

   function Recommended_Worker_Count (Job_Count : Positive) return Positive is
      CPUs     : constant Natural := Natural (System.Multiprocessors.Number_Of_CPUs);
      Physical : constant Positive := Natural'Max (1, CPUs / 2);
      Capped   : constant Positive := Natural'Min (4, Physical);
   begin
      return Natural'Min (Capped, Job_Count);
   end Recommended_Worker_Count;

   procedure Safe_Notify
     (Listener : Batch_Listener_Access;
      Snap     : Batch_Snapshot)
   is
      Listener_Faulted : Boolean := False;
      pragma Unreferenced (Listener_Faulted);
   begin
      if Listener /= null then
         Listener.On_Batch_Event (Snap);
      end if;
   exception
      when others =>
         -- rationale: isolate worker termination protocol from arbitrary user listener faults
         Listener_Faulted := True;
   end Safe_Notify;

   protected body Job_Queue is
      procedure Enqueue (Job : Batch_Job) is
      begin
         Items.Append (Job);
         Has_Work_Or_Closed := True;
      end Enqueue;

      procedure Close is
      begin
         Closed             := True;
         Has_Work_Or_Closed := True;
      end Close;

      entry Pop_Or_Shutdown
        (Job           : out Batch_Job;
         Job_Index     : out Natural;
         Shutting_Down : out Boolean) when Has_Work_Or_Closed
      is
      begin
         if Head <= Natural (Items.Length) then
            Job                := Items (Head);
            Job_Index          := Head;
            Head               := Head + 1;
            Shutting_Down      := False;
            Has_Work_Or_Closed := (Head <= Natural (Items.Length)) or else Closed;
         else
            Job           := (others => <>);
            Job_Index     := 0;
            Shutting_Down := True;
         end if;
      end Pop_Or_Shutdown;
   end Job_Queue;

   protected body Batch_Tracker is
      procedure Initialize (Total_Jobs : Natural; Worker_Count : Positive) is
      begin
         State          := (Total => Total_Jobs, others => <>);
         Active_Workers := Worker_Count;
         All_Done       := False;
      end Initialize;

      procedure Adjust_Spawned_Workers (Actual_Spawned : Natural) is
      begin
         if Actual_Spawned < Active_Workers then
            Active_Workers := Actual_Spawned;
         end if;
         if Active_Workers = 0 then
            State.Is_Finished := True;
            All_Done          := True;
         end if;
      end Adjust_Spawned_Workers;

      procedure Record_Outcome
        (Out_Path : Unbounded_String;
         Res      : Convert_Result;
         Snap     : out Batch_Snapshot)
      is
      begin
         State.Done      := State.Done + 1;
         State.Last_Path := Out_Path;
         if Res.Ok then
            State.Succeeded   := State.Succeeded + 1;
            State.Last_Detail := Res.Detail;
            State.Last_Error  := Null_Unbounded_String;
            if Length (State.First_Output) = 0 then
               State.First_Output := Out_Path;
            end if;
            if Res.Has_Unrendered_Bg then
               State.Has_Bg_Warning := True;
            end if;
         elsif Res.Was_Cancelled then
            State.Cancelled   := True;
            State.Last_Detail := Null_Unbounded_String;
            State.Last_Error  := Res.Err_Text;
         else
            State.Failed      := State.Failed + 1;
            State.Last_Detail := Null_Unbounded_String;
            State.Last_Error  := Res.Err_Text;
         end if;
         Snap := State;
      end Record_Outcome;

      procedure Worker_Exiting
        (Is_Last    : out Boolean;
         Was_Cancel : Boolean;
         Final_Snap : out Batch_Snapshot)
      is
      begin
         if Was_Cancel then
            State.Cancelled := True;
         end if;
         if Active_Workers > 0 then
            Active_Workers := Active_Workers - 1;
         end if;
         Is_Last := (Active_Workers = 0);
         if Is_Last then
            State.Is_Finished := True;
            All_Done          := True;
         end if;
         Final_Snap := State;
      end Worker_Exiting;

      entry Wait_All_Done when All_Done is
      begin
         null;
      end Wait_All_Done;

      function Get_Snapshot return Batch_Snapshot is
      begin
         return State;
      end Get_Snapshot;
   end Batch_Tracker;

   task body Batch_Worker is
      Preset_Ptr    : Preset_Access   := null;
      Schedule_Ptr  : Schedule_Access := null;
      Job           : Batch_Job;
      Job_Idx       : Natural := 0;
      Shutting_Down : Boolean := False;
      In_Flight     : Boolean := False;
      Exited        : Boolean := False;

      procedure Complete_Worker_Exit is
         Is_Last : Boolean := False;
         F_Snap  : Batch_Snapshot;
      begin
         if not Exited then
            Exited := True;
            Tracker.Worker_Exiting (Is_Last, Cancel.Is_Cancelled, F_Snap);
            if Is_Last then
               Safe_Notify (Listener, F_Snap);
            end if;
         end if;
      end Complete_Worker_Exit;
   begin
      Preset_Ptr   := new Bwg_Preset;
      Schedule_Ptr := new Gnaural_Schedule;

      loop
         Queue.Pop_Or_Shutdown (Job, Job_Idx, Shutting_Down);
         exit when Shutting_Down;
         In_Flight := True;

         declare
            Res             : Convert_Result;
            Unused_Next_Off : Natural;
            P_Status        : Parse_Status;
            Dir_Ok          : Boolean := True;
            Snap            : Batch_Snapshot;
         begin
            if Cancel.Is_Cancelled then
               Res.Was_Cancelled := True;
               Res.Err_Text      := To_Unbounded_String ("Cancelled.");
            elsif Job.Bytes = null then
               Res.Err_Text := To_Unbounded_String ("Missing source file buffer.");
            else
               Ensure_Dir_Exists (To_String (Job.Out_Dir), Dir_Ok);
               if not Dir_Ok then
                  Res.Err_Text := To_Unbounded_String
                    ("Failed to create output directory: " & To_String (Job.Out_Dir));
               else
                  Parse_Preset
                    (Job.Bytes.all, Job.Header, Job.Preset_Offset,
                     Preset_Ptr.all, Unused_Next_Off, P_Status);
                  pragma Unreferenced (Unused_Next_Off);

                  if P_Status /= Status_Ok then
                     Res.Err_Text := To_Unbounded_String
                       ("Parse error: " & Parse_Status'Image (P_Status));
                  else
                     Convert_Preset_To_File
                       (Preset      => Preset_Ptr.all,
                        Schedule    => Schedule_Ptr.all,
                        Out_Path    => To_String (Job.Out_Path),
                        Fmt         => Job.Fmt,
                        Normalize   => Job.Normalize,
                        Max_Seconds => Job.Max_Seconds,
                        Result      => Res,
                        Cancel      => Cancel,
                        Job_Id      => Job_Idx);
                  end if;
               end if;
            end if;

            Tracker.Record_Outcome (Job.Out_Path, Res, Snap);
            In_Flight := False;
            Safe_Notify (Listener, Snap);
         exception
            when E : others =>
               declare
                  Fail_Res : Convert_Result;
                  E_Snap   : Batch_Snapshot;
               begin
                  Fail_Res.Err_Text := To_Unbounded_String
                    ("Worker exception: " & Ada.Exceptions.Exception_Message (E));
                  Tracker.Record_Outcome (Job.Out_Path, Fail_Res, E_Snap);
                  In_Flight := False;
                  Safe_Notify (Listener, E_Snap);
               exception
                  when others =>
                     In_Flight := False;
               end;
         end;
      end loop;

      Free_Preset (Preset_Ptr);
      Free_Schedule (Schedule_Ptr);
      Complete_Worker_Exit;
   exception
      when E : others =>
         if In_Flight then
            declare
               Record_Faulted : Boolean := False;
               pragma Unreferenced (Record_Faulted);
            begin
               declare
                  Fail_Res : Convert_Result;
                  E_Snap   : Batch_Snapshot;
               begin
                  Fail_Res.Err_Text := To_Unbounded_String
                    ("Fatal worker exception: " & Ada.Exceptions.Exception_Message (E));
                  Tracker.Record_Outcome (Job.Out_Path, Fail_Res, E_Snap);
               end;
            exception
               when others =>
                  -- rationale: guarantee Complete_Worker_Exit always executes on secondary fault
                  Record_Faulted := True;
            end;
            In_Flight := False;
         end if;
         Free_Preset (Preset_Ptr);
         Free_Schedule (Schedule_Ptr);
         Complete_Worker_Exit;
   end Batch_Worker;

   function Start_Batch
     (Jobs        : Job_Vectors.Vector;
      Listener    : Batch_Listener_Access := null;
      Max_Workers : Natural               := 0) return Batch_Run_Access
   is
      Total : constant Natural := Natural (Jobs.Length);
   begin
      if Total = 0 then
         declare
            Empty_Snap : Batch_Snapshot;
         begin
            Empty_Snap.Is_Finished := True;
            Safe_Notify (Listener, Empty_Snap);
         end;
         return null;
      end if;

      declare
         Capped_Req : constant Natural :=
           Natural'Min (Max_Workers, Max_Worker_Pool_Size);
         Num_W   : constant Positive :=
           (if Capped_Req > 0 then Natural'Min (Capped_Req, Total)
            else Recommended_Worker_Count (Total));
         Run     : Batch_Run_Access := new Batch_Run;
         Spawned : Natural := 0;
      begin
         Run.Listener := Listener;
         Run.Tracker.Initialize (Total_Jobs => Total, Worker_Count => Num_W);

         for Job of Jobs loop
            Run.Queue.Enqueue (Job);
         end loop;
         Run.Queue.Close;

         begin
            --  Spawn bounded workers with non-null protected access discriminants.
            Run.Workers := new Worker_Array (1 .. Num_W);
            for I in 1 .. Num_W loop
               Run.Workers (I) := new Batch_Worker
                 (Queue    => Run.Queue'Unchecked_Access,
                  Cancel   => Run.Cancel'Unchecked_Access,
                  Tracker  => Run.Tracker'Unchecked_Access,
                  Listener => Listener);
               Spawned := I;
            end loop;
         exception
            when others =>
               --  Quiesce and reclaim already-spawned workers before re-raising
               --  so borrowed Job.Bytes buffers can never be read after free.
               declare
                  Unused_Snap : Batch_Snapshot;
               begin
                  Run.Cancel.Request_Cancel;
                  Run.Tracker.Adjust_Spawned_Workers (Spawned);
                  Wait_And_Destroy (Run, Unused_Snap);
                  pragma Unreferenced (Unused_Snap);
               end;
               raise;
         end;
         return Run;
      end;
   end Start_Batch;

   procedure Request_Cancel (Run : Batch_Run_Access) is
   begin
      if Run /= null then
         Run.Cancel.Request_Cancel;
      end if;
   end Request_Cancel;

   procedure Wait_And_Destroy
     (Run         : in out Batch_Run_Access;
      Final_State : out Batch_Snapshot)
   is
      Deadline : Ada.Real_Time.Time;
      Next_Try : Ada.Real_Time.Time;
      All_Term : Boolean := True;
   begin
      Final_State := (others => <>);
      if Run = null then
         return;
      end if;

      --  Bounded wait on Wait_All_Done using monotonic Ada.Real_Time deadline.
      select
         Run.Tracker.Wait_All_Done;
      or
         delay until Ada.Real_Time.Clock + Ada.Real_Time.Seconds (Join_Timeout_Sec);
         Run.Cancel.Request_Cancel;
         select
            Run.Tracker.Wait_All_Done;
         or
            delay until Ada.Real_Time.Clock + Ada.Real_Time.Seconds (5);
         end select;
      end select;

      Deadline := Ada.Real_Time.Clock + Ada.Real_Time.Seconds (5);

      if Run.Workers /= null then
         for I in Run.Workers'Range loop
            if Run.Workers (I) /= null then
               Next_Try := Ada.Real_Time.Clock;
               while not Run.Workers (I)'Terminated
                 and then Ada.Real_Time.Clock < Deadline
               loop
                  Next_Try := Next_Try + Ada.Real_Time.Milliseconds (Join_Poll_Step_Ms);
                  delay until Next_Try;
               end loop;
               if Run.Workers (I)'Terminated then
                  Free_Worker (Run.Workers (I));
               else
                  All_Term := False;
               end if;
            end if;
         end loop;
         if All_Term then
            Free_Workers (Run.Workers);
         end if;
      end if;

      Final_State := Run.Tracker.Get_Snapshot;
      if All_Term then
         Free_Run (Run);
      else
         --  Never free a live task's discriminant target; null caller's handle
         --  to prevent double-destroy while preserving memory safety.
         Run := null;
      end if;
   end Wait_And_Destroy;

end Bwg_Batch_Pool;
