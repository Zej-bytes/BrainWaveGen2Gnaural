pragma SPARK_Mode (Off);

with Ada.Containers.Vectors;
with Ada.Strings.Unbounded; use Ada.Strings.Unbounded;
with Bwg_App_Common;        use Bwg_App_Common;
with Bwg_File_IO;           use Bwg_File_IO;
with Bwg_Types;             use Bwg_Types;

package Bwg_Batch_Pool is

   type Batch_Job is record
      Bytes         : Byte_Array_Access := null;  --  borrowed read-only until Wait_And_Destroy
      Header        : Bwg_Header;
      Preset_Offset : Natural           := 0;
      Out_Path      : Unbounded_String  := Null_Unbounded_String;
      Out_Dir       : Unbounded_String  := Null_Unbounded_String;
      Fmt           : Export_Format     := Fmt_Gnaural;
      Normalize     : Boolean           := True;
      Max_Seconds   : Natural           := 0;
   end record;

   package Job_Vectors is new Ada.Containers.Vectors
     (Index_Type => Positive, Element_Type => Batch_Job);

   type Batch_Snapshot is record
      Done           : Natural          := 0;
      Total          : Natural          := 0;
      Succeeded      : Natural          := 0;
      Failed         : Natural          := 0;
      Cancelled      : Boolean          := False;
      Has_Bg_Warning : Boolean          := False;
      Is_Finished    : Boolean          := False;
      First_Output   : Unbounded_String := Null_Unbounded_String;
      Last_Path      : Unbounded_String := Null_Unbounded_String;
      Last_Detail    : Unbounded_String := Null_Unbounded_String;
      Last_Error     : Unbounded_String := Null_Unbounded_String;
   end record;

   --  Tagged interface for cross-task progress delivery (avoids Ada
   --  accessibility errors on stored access-to-subprogram callbacks).
   type Batch_Listener is limited interface;
   type Batch_Listener_Access is access all Batch_Listener'Class;

   procedure On_Batch_Event
     (Self  : in out Batch_Listener;
      Event : Batch_Snapshot) is abstract;

   --  Opaque heap-allocated batch run handle.
   type Batch_Run is limited private;
   type Batch_Run_Access is access all Batch_Run;

   function Recommended_Worker_Count (Job_Count : Positive) return Positive;

   --  Thread-safe directory creation helper (guaranteed to release Dir_Mutex
   --  on every normal and exception path).
   procedure Ensure_Dir_Exists (Dir : String; Ok : out Boolean);

   --  Launch a bounded multi-core worker pool over Jobs.
   --  Caller must keep all referenced Byte_Array_Access buffers alive until
   --  Wait_And_Destroy returns.
   function Start_Batch
     (Jobs        : Job_Vectors.Vector;
      Listener    : Batch_Listener_Access := null;
      Max_Workers : Natural               := 0) return Batch_Run_Access;

   --  Request cooperative cancellation (safe to call from UI thread).
   procedure Request_Cancel (Run : Batch_Run_Access);

   --  Wait for all worker tasks to terminate cleanly, populate Final_State,
   --  and release the Batch_Run handle.
   procedure Wait_And_Destroy
     (Run         : in out Batch_Run_Access;
      Final_State : out Batch_Snapshot);

private

   protected type Job_Queue is
      procedure Enqueue (Job : Batch_Job);
      procedure Close;
      entry Pop_Or_Shutdown
        (Job           : out Batch_Job;
         Job_Index     : out Natural;
         Shutting_Down : out Boolean);
   private
      Items              : Job_Vectors.Vector;
      Head               : Positive := 1;
      Closed             : Boolean  := False;
      Has_Work_Or_Closed : Boolean  := False;
   end Job_Queue;

   type Job_Queue_Access is not null access all Job_Queue;

   protected type Batch_Tracker is
      procedure Initialize (Total_Jobs : Natural; Worker_Count : Positive);
      procedure Adjust_Spawned_Workers (Actual_Spawned : Natural);
      procedure Record_Outcome
        (Out_Path    : Unbounded_String;
         Res         : Convert_Result;
         Snap        : out Batch_Snapshot);
      procedure Worker_Exiting
        (Is_Last     : out Boolean;
         Was_Cancel  : Boolean;
         Final_Snap  : out Batch_Snapshot);
      entry Wait_All_Done;
      function Get_Snapshot return Batch_Snapshot;
   private
      State          : Batch_Snapshot;
      Active_Workers : Natural := 0;
      All_Done       : Boolean := True;
   end Batch_Tracker;

   type Batch_Tracker_Access is not null access all Batch_Tracker;

   task type Batch_Worker
     (Queue    : Job_Queue_Access;
      Cancel   : not null Cancel_Token_Access;
      Tracker  : Batch_Tracker_Access;
      Listener : Batch_Listener_Access)
   with Storage_Size => 2 * 1024 * 1024;

   type Batch_Worker_Access is access Batch_Worker;
   type Worker_Array is array (Positive range <>) of Batch_Worker_Access;
   type Worker_Array_Access is access Worker_Array;

   type Batch_Run is limited record
      Queue    : aliased Job_Queue;
      Cancel   : aliased Cancel_Token;
      Tracker  : aliased Batch_Tracker;
      Listener : Batch_Listener_Access := null;
      Workers  : Worker_Array_Access   := null;
   end record;

end Bwg_Batch_Pool;
