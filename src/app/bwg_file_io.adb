pragma SPARK_Mode (Off);

with Ada.Directories;
with Ada.Streams;
with Ada.Streams.Stream_IO;
with Ada.Strings.Unbounded; use Ada.Strings.Unbounded;
with Ada.Unchecked_Deallocation;
with Interfaces;
with Gnaural_Converter; use Gnaural_Converter;
with Gnaural_Xml;       use Gnaural_Xml;

package body Bwg_File_IO is

   Read_Chunk_Bytes : constant := 65_536;
   Xml_Flush_Size   : constant := 16_384;

   procedure Deallocate is new Ada.Unchecked_Deallocation
     (Object => Byte_Array, Name => Byte_Array_Access);

   procedure Free_Bytes (Ptr : in out Byte_Array_Access) is
   begin
      if Ptr /= null then
         Deallocate (Ptr);
      end if;
   end Free_Bytes;

   procedure Try_Delete_File (Path : String) is
   begin
      if Ada.Directories.Exists (Path) then
         Ada.Directories.Delete_File (Path);
      end if;
   exception
      when others =>
         -- rationale: best-effort temporary file cleanup during error recovery
         null;
   end Try_Delete_File;

   procedure Commit_Temp_File
     (Tmp_Path   : String;
      Final_Path : String;
      Success    : out Boolean)
   is
   begin
      Success := False;
      if Ada.Directories.Exists (Final_Path) then
         Ada.Directories.Delete_File (Final_Path);
      end if;
      Ada.Directories.Rename (Tmp_Path, Final_Path);
      Success := True;
   exception
      when others =>
         Try_Delete_File (Tmp_Path);
         Success := False;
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
         when others =>
            if Is_Open (File) then
               Close (File);
            end if;
            Deallocate (Result);
            Data    := null;
            Success := False;
      end;
   exception
      when others =>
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
      Success  : out Boolean)
   is
      use Ada.Streams.Stream_IO;

      LF       : constant Character := Character'Val (10);
      Tmp_Path : constant String    := Path & ".bwgtmp";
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
      Success := False;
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
      Commit_Temp_File (Tmp_Path, Path, Success);
   exception
      when others =>
         if Is_Open (File) then
            Close (File);
         end if;
         Try_Delete_File (Tmp_Path);
         Success := False;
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
      Cancel      : Cancel_Token_Access := null)
   is
      use Ada.Streams.Stream_IO;
      use Interfaces;

      Tmp_Path   : constant String := Path & ".bwgtmp";
      File       : File_Type;
      State      : Synth_State;
      Chunk_Buf  : Byte_Array (0 .. Chunk_Max_Bytes - 1);
      Byte_Count : Natural := 0;
   begin
      Success := False;
      Plan_Wav_Render (Preset, Normalize, Max_Seconds, Plan);
      if Plan.Status /= Wav_Ok then
         return;
      end if;

      if Cancel /= null and then Cancel.Is_Cancelled then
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
            Close (File);
            Try_Delete_File (Tmp_Path);
            Success := False;
            return;
         end if;
         exit when State.Frame_Pos >= Plan.Total_Frames;
         Render_Wav_Chunk (Preset, Plan, State, Chunk_Buf, Byte_Count);
         exit when Byte_Count = 0;
         Write_Raw_Bytes (File, Chunk_Buf, Byte_Count);
      end loop;

      Close (File);
      Commit_Temp_File (Tmp_Path, Path, Success);
   exception
      when others =>
         if Is_Open (File) then
            Close (File);
         end if;
         Try_Delete_File (Tmp_Path);
         Success := False;
   end Write_Wav_File;

   procedure Convert_Preset_To_File
     (Preset      : Bwg_Preset;
      Schedule    : in out Gnaural_Schedule;
      Out_Path    : String;
      Fmt         : Export_Format;
      Normalize   : Boolean;
      Max_Seconds : Natural;
      Result      : out Convert_Result;
      Cancel      : Cancel_Token_Access := null)
   is
      use Interfaces;
      C_Status : Convert_Status;
      W_Plan   : Wav_Render_Plan;
      Write_Ok : Boolean;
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

         Write_Gnaural_File (Out_Path, Schedule, Write_Ok);
         if not Write_Ok then
            Result.Err_Text := To_Unbounded_String ("Failed to write output file.");
            return;
         end if;

         Result.Ok               := True;
         Result.Truncated_Points := Schedule.Breakpoints_Truncated;
         Result.Detail           := To_Unbounded_String
           (Trim (Natural'Image (Schedule.Voice_Count)) & " voices, "
            & Trim (Natural'Image (Schedule.Total_Entry_Count)) & " entries"
            & (if Schedule.Breakpoints_Truncated then " (breakpoints capped)" else ""));
      else
         Write_Wav_File (Out_Path, Preset, Normalize, Max_Seconds, W_Plan, Write_Ok, Cancel);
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
            Result.Err_Text := To_Unbounded_String ("Failed to write WAV file.");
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
