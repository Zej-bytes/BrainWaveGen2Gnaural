pragma SPARK_Mode (Off);

with Ada.Directories;
with Ada.Exceptions;
with Ada.IO_Exceptions;
with Ada.Streams;
with Ada.Streams.Stream_IO;
with Ada.Unchecked_Deallocation;
with Interfaces;
with Interfaces.C;
with System;
with Gnaural_Converter; use Gnaural_Converter;
with Gnaural_Xml;       use Gnaural_Xml;

package body Bwg_File_IO is

   use Interfaces;
   use Interfaces.C;

   Read_Chunk_Bytes : constant := 65_536;
   Xml_Flush_Size   : constant := 16_384;

   CP_UTF8                   : constant Unsigned_32 := 65_001;
   MOVEFILE_REPLACE_EXISTING : constant Unsigned_32 := 16#0000_0001#;
   MOVEFILE_WRITE_THROUGH    : constant Unsigned_32 := 16#0000_0008#;

   type Wchar_Array is array (size_t range <>) of aliased wchar_t
   with Convention => C;

   function MultiByteToWideChar
     (CodePage       : Unsigned_32;
      DwFlags        : Unsigned_32;
      LpMultiByteStr : System.Address;
      CbMultiByte    : Interfaces.C.int;
      LpWideCharStr  : System.Address;
      CchWideChar    : Interfaces.C.int) return Interfaces.C.int
   with Import, Convention => Stdcall, External_Name => "MultiByteToWideChar";

   function MoveFileExW
     (LpExistingFileName : System.Address;
      LpNewFileName      : System.Address;
      DwFlags            : Unsigned_32) return Interfaces.C.int
   with Import, Convention => Stdcall, External_Name => "MoveFileExW";

   function GetLastError return Unsigned_32
   with Import, Convention => Stdcall, External_Name => "GetLastError";

   protected Unique_Temp_Seq is
      procedure Next_Id (Val : out Positive);
   private
      Seq : Natural := 0;
   end Unique_Temp_Seq;

   protected body Unique_Temp_Seq is
      procedure Next_Id (Val : out Positive) is
      begin
         if Seq >= Natural'Last - 1 then
            Seq := 1;
         else
            Seq := Seq + 1;
         end if;
         Val := Seq;
      end Next_Id;
   end Unique_Temp_Seq;

   function Make_Temp_Path (Final_Path : String; Job_Id : Natural) return String is
      Seq_Val : Positive;
   begin
      Unique_Temp_Seq.Next_Id (Seq_Val);
      return Final_Path
             & ".j" & Trim (Natural'Image (Job_Id))
             & "_" & Trim (Positive'Image (Seq_Val))
             & ".bwgtmp";
   end Make_Temp_Path;

   function Path_To_Wide (S : String) return Wchar_Array is
   begin
      if S'Length = 0 then
         return [0 => wide_nul];
      end if;

      declare
         Need : constant Interfaces.C.int :=
           MultiByteToWideChar
             (CodePage       => CP_UTF8,
              DwFlags        => 0,
              LpMultiByteStr => S (S'First)'Address,
              CbMultiByte    => Interfaces.C.int (S'Length),
              LpWideCharStr  => System.Null_Address,
              CchWideChar    => 0);
      begin
         if Need <= 0 then
            declare
               Fallback : Wchar_Array (0 .. size_t (S'Length)) := [others => wide_nul];
            begin
               for I in S'Range loop
                  Fallback (size_t (I - S'First)) := wchar_t'Val (Character'Pos (S (I)));
               end loop;
               return Fallback;
            end;
         end if;

         declare
            Res : aliased Wchar_Array (0 .. size_t (Need)) := [others => wide_nul];
            Got : constant Interfaces.C.int :=
              MultiByteToWideChar
                (CodePage       => CP_UTF8,
                 DwFlags        => 0,
                 LpMultiByteStr => S (S'First)'Address,
                 CbMultiByte    => Interfaces.C.int (S'Length),
                 LpWideCharStr  => Res (0)'Address,
                 CchWideChar    => Need);
            pragma Unreferenced (Got);
         begin
            Res (size_t (Need)) := wide_nul;
            return Res;
         end;
      end;
   end Path_To_Wide;

   procedure Deallocate is new Ada.Unchecked_Deallocation
     (Object => Byte_Array, Name => Byte_Array_Access);

   procedure Free_Bytes (Ptr : in out Byte_Array_Access) is
   begin
      if Ptr /= null then
         Deallocate (Ptr);
      end if;
   end Free_Bytes;

   procedure Try_Delete_File (Path : String; Deleted : out Boolean) is
   begin
      if Ada.Directories.Exists (Path) then
         Ada.Directories.Delete_File (Path);
      end if;
      Deleted := True;
   exception
      when Ada.IO_Exceptions.Name_Error
         | Ada.IO_Exceptions.Use_Error
         | Ada.IO_Exceptions.Status_Error =>
         -- rationale: best-effort temporary file cleanup during error recovery
         Deleted := False;
   end Try_Delete_File;

   procedure Safe_Close
     (File   : in out Ada.Streams.Stream_IO.File_Type;
      Closed : out Boolean)
   is
   begin
      if Ada.Streams.Stream_IO.Is_Open (File) then
         Ada.Streams.Stream_IO.Close (File);
      end if;
      Closed := True;
   exception
      when Ada.IO_Exceptions.Status_Error | Ada.IO_Exceptions.Use_Error =>
         -- rationale: secondary close error during exception cleanup cannot be recovered
         Closed := False;
   end Safe_Close;

   procedure Commit_Temp_File
     (Tmp_Path   : String;
      Final_Path : String;
      Success    : out Boolean;
      Err_Msg    : out Unbounded_String)
   is
      Tmp_W      : aliased constant Wchar_Array := Path_To_Wide (Tmp_Path);
      Final_W    : aliased constant Wchar_Array := Path_To_Wide (Final_Path);
      Rc         : Interfaces.C.int;
      Err_C      : Unsigned_32;
      Unused_Del : Boolean;
   begin
      Rc := MoveFileExW
        (LpExistingFileName => Tmp_W (Tmp_W'First)'Address,
         LpNewFileName      => Final_W (Final_W'First)'Address,
         DwFlags            => MOVEFILE_REPLACE_EXISTING or MOVEFILE_WRITE_THROUGH);
      if Rc /= 0 then
         Success := True;
         Err_Msg := Null_Unbounded_String;
      else
         Err_C := GetLastError;
         Try_Delete_File (Tmp_Path, Unused_Del);
         pragma Unreferenced (Unused_Del);
         Success := False;
         Err_Msg := To_Unbounded_String
           ("Atomic file commit failed (Win32 error" & Unsigned_32'Image (Err_C) & ")");
      end if;
   end Commit_Temp_File;

   procedure Read_File_Bytes
     (Path    : String;
      Data    : out Byte_Array_Access;
      Success : out Boolean)
   is
      use Ada.Streams;
      use Ada.Streams.Stream_IO;
      use type Ada.Directories.File_Size;

      File      : File_Type;
      File_Size : Ada.Directories.File_Size;
      Max_Bytes : constant Ada.Directories.File_Size :=
        Ada.Directories.File_Size (Max_Bwg_File_Size);
   begin
      Data    := null;
      Success := False;

      if not Ada.Directories.Exists (Path) then
         return;
      end if;

      File_Size := Ada.Directories.Size (Path);
      if File_Size = 0 or else File_Size > Max_Bytes then
         return;
      end if;

      declare
         Len    : constant Natural := Natural (File_Size);
         Chunk  : Stream_Element_Array (1 .. Stream_Element_Offset (Read_Chunk_Bytes));
         Last   : Stream_Element_Offset;
         Offset : Natural := 0;
         Result : Byte_Array_Access := new Byte_Array (0 .. Len - 1);
      begin
         Open (File, In_File, Path);

         while Offset < Len loop
            declare
               Rem_Bytes : constant Natural := Len - Offset;
               Want      : constant Stream_Element_Offset :=
                 Stream_Element_Offset (Natural'Min (Rem_Bytes, Read_Chunk_Bytes));
            begin
               Read (File, Chunk (1 .. Want), Last);
               if Last < 1 then
                  exit;
               end if;
               for I in 1 .. Last loop
                  Result (Offset + Natural (I - 1)) := Byte (Chunk (I));
               end loop;
               Offset := Offset + Natural (Last);
            end;
         end loop;

         Close (File);

         if Offset /= Len then
            Deallocate (Result);
            return;
         end if;

         Data    := Result;
         Success := True;
      exception
         when Ada.IO_Exceptions.Name_Error
            | Ada.IO_Exceptions.Use_Error
            | Ada.IO_Exceptions.Status_Error
            | Ada.IO_Exceptions.Mode_Error
            | Ada.IO_Exceptions.End_Error
            | Ada.IO_Exceptions.Data_Error
            | Ada.IO_Exceptions.Device_Error =>
            declare
               Unused_Cl : Boolean;
            begin
               if Is_Open (File) then
                  Safe_Close (File, Unused_Cl);
                  pragma Unreferenced (Unused_Cl);
               end if;
            end;
            Deallocate (Result);
            Data    := null;
            Success := False;
         when others =>
            declare
               Unused_Cl : Boolean;
            begin
               if Is_Open (File) then
                  Safe_Close (File, Unused_Cl);
                  pragma Unreferenced (Unused_Cl);
               end if;
            end;
            Deallocate (Result);
            raise;
      end;
   exception
      when Ada.IO_Exceptions.Name_Error
         | Ada.IO_Exceptions.Use_Error
         | Ada.IO_Exceptions.Status_Error
         | Ada.IO_Exceptions.Device_Error =>
         Data    := null;
         Success := False;
   end Read_File_Bytes;

   procedure Write_Chunk
     (File : Ada.Streams.Stream_IO.File_Type;
      S    : String)
   is
      use Ada.Streams;
      Buf : Stream_Element_Array (1 .. Stream_Element_Offset (S'Length));
   begin
      if S'Length = 0 then
         return;
      end if;
      for I in S'Range loop
         Buf (Stream_Element_Offset (I - S'First + 1)) :=
           Stream_Element (Character'Pos (S (I)));
      end loop;
      Ada.Streams.Stream_IO.Write (File, Buf);
   end Write_Chunk;

   procedure Write_Gnaural_File
     (Path     : String;
      Schedule : Gnaural_Schedule;
      Success  : out Boolean;
      Job_Id   : Natural := 0;
      Err_Msg  : out Unbounded_String)
   is
      use Ada.Streams.Stream_IO;

      LF       : constant Character := Character'Val (10);
      Tmp_Path : constant String    := Make_Temp_Path (Path, Job_Id);
      File     : File_Type;
      Buf      : Xml_Buffer;
      Last     : Xml_Length;
      E_Buf    : Entry_Buffer;
      E_Last   : Entry_Length;
      Out_Buf  : String (1 .. Xml_Flush_Size);
      Out_Pos  : Natural := 0;

      procedure Flush_Out is
      begin
         if Out_Pos > 0 then
            Write_Chunk (File, Out_Buf (1 .. Out_Pos));
            Out_Pos := 0;
         end if;
      end Flush_Out;

      procedure Append_Out (S : String) is
      begin
         if S'Length = 0 then
            return;
         end if;
         if S'Length >= Out_Buf'Length then
            Flush_Out;
            Write_Chunk (File, S);
            return;
         end if;
         if Out_Pos + S'Length > Out_Buf'Length then
            Flush_Out;
         end if;
         Out_Buf (Out_Pos + 1 .. Out_Pos + S'Length) := S;
         Out_Pos := Out_Pos + S'Length;
      end Append_Out;
   begin
      Err_Msg := Null_Unbounded_String;
      Create (File, Out_File, Tmp_Path);

      Format_Schedule_Header (Schedule, Buf, Last);
      Append_Out (Buf (1 .. Last));

      for VI in 1 .. Schedule.Voice_Count loop
         Format_Voice_Header (Schedule.Voices (VI), Buf, Last);
         Append_Out (Buf (1 .. Last));

         for EI in 1 .. Schedule.Voices (VI).Entry_Count loop
            Format_Entry
              (Parent_Id => Schedule.Voices (VI).Id,
               Item      => Schedule.Voices (VI).Entries (EI),
               Buf       => E_Buf,
               Last      => E_Last);
            Append_Out (E_Buf (1 .. E_Last));
         end loop;

         Append_Out ("</entries>" & LF & "</voice>" & LF);
      end loop;

      Append_Out ("</schedule>" & LF);
      Flush_Out;
      Close (File);
      Commit_Temp_File (Tmp_Path, Path, Success, Err_Msg);
   exception
      when E : Ada.IO_Exceptions.Name_Error
             | Ada.IO_Exceptions.Use_Error
             | Ada.IO_Exceptions.Status_Error
             | Ada.IO_Exceptions.Mode_Error
             | Ada.IO_Exceptions.Device_Error =>
         declare
            Unused_Cl  : Boolean;
            Unused_Del : Boolean;
         begin
            if Is_Open (File) then
               Safe_Close (File, Unused_Cl);
               pragma Unreferenced (Unused_Cl);
            end if;
            Try_Delete_File (Tmp_Path, Unused_Del);
            pragma Unreferenced (Unused_Del);
         end;
         Success := False;
         Err_Msg := To_Unbounded_String
           (Ada.Exceptions.Exception_Name (E) & ": "
            & Ada.Exceptions.Exception_Message (E));
      when others =>
         declare
            Unused_Cl  : Boolean;
            Unused_Del : Boolean;
         begin
            if Is_Open (File) then
               Safe_Close (File, Unused_Cl);
               pragma Unreferenced (Unused_Cl);
            end if;
            Try_Delete_File (Tmp_Path, Unused_Del);
            pragma Unreferenced (Unused_Del);
         end;
         raise;
   end Write_Gnaural_File;

   procedure Write_Gnaural_File
     (Path     : String;
      Schedule : Gnaural_Schedule;
      Success  : out Boolean)
   is
      Unused_Err : Unbounded_String;
   begin
      Write_Gnaural_File (Path, Schedule, Success, 0, Unused_Err);
      pragma Unreferenced (Unused_Err);
   end Write_Gnaural_File;

   procedure Write_Raw_Bytes
     (File  : Ada.Streams.Stream_IO.File_Type;
      Bytes : Byte_Array;
      Count : Natural)
   is
      use Ada.Streams;
      Out_Buf : Stream_Element_Array (1 .. Stream_Element_Offset (Count));
   begin
      if Count = 0 then
         return;
      end if;
      for I in 0 .. Count - 1 loop
         Out_Buf (Stream_Element_Offset (I + 1)) :=
           Stream_Element (Bytes (Bytes'First + I));
      end loop;
      Ada.Streams.Stream_IO.Write (File, Out_Buf);
   end Write_Raw_Bytes;

   procedure Write_Wav_File
     (Path        : String;
      Preset      : Bwg_Preset;
      Normalize   : Boolean;
      Max_Seconds : Natural;
      Plan        : out Wav_Render_Plan;
      Success     : out Boolean;
      Cancel      : Cancel_Token_Access := null;
      Job_Id      : Natural             := 0;
      Err_Msg     : out Unbounded_String)
   is
      use Ada.Streams.Stream_IO;

      Tmp_Path   : constant String := Make_Temp_Path (Path, Job_Id);
      File       : File_Type;
      State      : Synth_State;
      Chunk_Buf  : Byte_Array (0 .. Chunk_Max_Bytes - 1);
      Byte_Count : Natural := 0;
   begin
      Err_Msg := Null_Unbounded_String;
      Plan_Wav_Render (Preset, Normalize, Max_Seconds, Plan);
      if Plan.Status /= Wav_Ok then
         Success := False;
         return;
      end if;

      if Cancel /= null and then Cancel.Is_Cancelled then
         Success := False;
         return;
      end if;

      Create (File, Out_File, Tmp_Path);
      declare
         Header : constant Byte_Array := Make_Wav_Header (Plan.Total_Frames);
      begin
         Write_Raw_Bytes (File, Header, Header'Length);
      end;

      Init_Synth (State);
      loop
         if Cancel /= null and then Cancel.Is_Cancelled then
            declare
               Unused_Del : Boolean;
            begin
               Close (File);
               Try_Delete_File (Tmp_Path, Unused_Del);
               pragma Unreferenced (Unused_Del);
               Success := False;
               return;
            end;
         end if;
         exit when State.Frame_Pos >= Plan.Total_Frames;
         Render_Wav_Chunk (Preset, Plan, State, Chunk_Buf, Byte_Count);
         exit when Byte_Count = 0;
         Write_Raw_Bytes (File, Chunk_Buf, Byte_Count);
      end loop;

      Close (File);
      Commit_Temp_File (Tmp_Path, Path, Success, Err_Msg);
   exception
      when E : Ada.IO_Exceptions.Name_Error
             | Ada.IO_Exceptions.Use_Error
             | Ada.IO_Exceptions.Status_Error
             | Ada.IO_Exceptions.Mode_Error
             | Ada.IO_Exceptions.Device_Error =>
         declare
            Unused_Cl  : Boolean;
            Unused_Del : Boolean;
         begin
            if Is_Open (File) then
               Safe_Close (File, Unused_Cl);
               pragma Unreferenced (Unused_Cl);
            end if;
            Try_Delete_File (Tmp_Path, Unused_Del);
            pragma Unreferenced (Unused_Del);
         end;
         Success := False;
         Err_Msg := To_Unbounded_String
           (Ada.Exceptions.Exception_Name (E) & ": "
            & Ada.Exceptions.Exception_Message (E));
      when others =>
         declare
            Unused_Cl  : Boolean;
            Unused_Del : Boolean;
         begin
            if Is_Open (File) then
               Safe_Close (File, Unused_Cl);
               pragma Unreferenced (Unused_Cl);
            end if;
            Try_Delete_File (Tmp_Path, Unused_Del);
            pragma Unreferenced (Unused_Del);
         end;
         raise;
   end Write_Wav_File;

   procedure Write_Wav_File
     (Path        : String;
      Preset      : Bwg_Preset;
      Normalize   : Boolean;
      Max_Seconds : Natural;
      Plan        : out Wav_Render_Plan;
      Success     : out Boolean;
      Cancel      : Cancel_Token_Access := null)
   is
      Unused_Err : Unbounded_String;
   begin
      Write_Wav_File (Path, Preset, Normalize, Max_Seconds, Plan, Success, Cancel, 0, Unused_Err);
      pragma Unreferenced (Unused_Err);
   end Write_Wav_File;

   procedure Convert_Preset_To_File
     (Preset      : Bwg_Preset;
      Schedule    : in out Gnaural_Schedule;
      Out_Path    : String;
      Fmt         : Export_Format;
      Normalize   : Boolean;
      Max_Seconds : Natural;
      Result      : out Convert_Result;
      Cancel      : Cancel_Token_Access := null;
      Job_Id      : Natural             := 0)
   is
      C_Status : Convert_Status;
      W_Plan   : Wav_Render_Plan;
      Write_Ok : Boolean;
      IO_Err   : Unbounded_String;
   begin
      Result := (others => <>);

      if Cancel /= null and then Cancel.Is_Cancelled then
         Result.Was_Cancelled := True;
         Result.Err_Text      := To_Unbounded_String ("Cancelled.");
         return;
      end if;

      if Fmt = Fmt_Gnaural then
         Convert_Preset (Preset, Normalize, Schedule, C_Status);
         if C_Status /= Convert_Ok then
            Result.Err_Text :=
              To_Unbounded_String ("Conversion error: " & Convert_Status'Image (C_Status));
            return;
         end if;

         Write_Gnaural_File (Out_Path, Schedule, Write_Ok, Job_Id, IO_Err);
         if not Write_Ok then
            if Length (IO_Err) > 0 then
               Result.Err_Text := To_Unbounded_String
                 ("Failed to write output file (" & To_String (IO_Err) & ").");
            else
               Result.Err_Text := To_Unbounded_String ("Failed to write output file.");
            end if;
            return;
         end if;

         Result.Ok               := True;
         Result.Truncated_Points := Schedule.Breakpoints_Truncated;
         Result.Detail           := To_Unbounded_String
           (Trim (Natural'Image (Schedule.Voice_Count)) & " voices, "
            & Trim (Natural'Image (Schedule.Total_Entry_Count)) & " entries"
            & (if Schedule.Breakpoints_Truncated then " (breakpoints capped)" else ""));
      else
         Write_Wav_File
           (Out_Path, Preset, Normalize, Max_Seconds, W_Plan, Write_Ok, Cancel, Job_Id, IO_Err);
         if Cancel /= null and then Cancel.Is_Cancelled then
            Result.Was_Cancelled := True;
            Result.Err_Text      := To_Unbounded_String ("Cancelled.");
            return;
         end if;
         if W_Plan.Status /= Wav_Ok then
            Result.Err_Text :=
              To_Unbounded_String ("WAV error: " & Wav_Status'Image (W_Plan.Status));
            return;
         end if;
         if not Write_Ok then
            if Length (IO_Err) > 0 then
               Result.Err_Text := To_Unbounded_String
                 ("Failed to write WAV file (" & To_String (IO_Err) & ").");
            else
               Result.Err_Text := To_Unbounded_String ("Failed to write WAV file.");
            end if;
            return;
         end if;

         declare
            Sec : constant I64 := W_Plan.Total_Frames / I64 (Sample_Rate_Hz);
         begin
            Result.Ok                := True;
            Result.Has_Unrendered_Bg := W_Plan.Has_Unrendered_Bg_Wav;
            Result.Detail            := To_Unbounded_String
              ("44.1kHz stereo WAV, " & Trim (I64'Image (Sec)) & "s"
               & (if W_Plan.Was_Capped then
                    " (capped from " & Trim (Natural'Image (W_Plan.Natural_Seconds)) & "s)"
                  else "")
               & (if W_Plan.Has_Unrendered_Bg_Wav then
                    " [bg WAV omitted]"
                  else ""));
         end;
      end if;
   end Convert_Preset_To_File;

end Bwg_File_IO;
