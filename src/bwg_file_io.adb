pragma SPARK_Mode (Off);

with Ada.Directories;
with Ada.Streams;
with Ada.Streams.Stream_IO;
with Ada.Unchecked_Deallocation;
with Interfaces;
with Gnaural_Xml; use Gnaural_Xml;

package body Bwg_File_IO is

   procedure Deallocate is new Ada.Unchecked_Deallocation
     (Object => Byte_Array, Name => Byte_Array_Access);

   procedure Free_Bytes (Ptr : in out Byte_Array_Access) is
   begin
      if Ptr /= null then
         Deallocate (Ptr);
      end if;
   end Free_Bytes;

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
      Max_Bytes : constant Ada.Directories.File_Size := 64 * 1024 * 1024;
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
         Buf    : Stream_Element_Array (1 .. Stream_Element_Offset (Len));
         Last   : Stream_Element_Offset;
         Result : Byte_Array_Access := new Byte_Array (0 .. Len - 1);
      begin
         Open (File, In_File, Path);
         Read (File, Buf, Last);
         Close (File);

         if Last /= Buf'Last then
            Deallocate (Result);
            return;
         end if;

         for I in 0 .. Len - 1 loop
            Result (I) := Byte (Buf (Stream_Element_Offset (I + 1)));
         end loop;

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

      LF   : constant Character := Character'Val (10);
      File : File_Type;
      Buf  : Xml_Buffer;
      Last : Xml_Length;
   begin
      Success := False;
      Create (File, Out_File, Path);

      Format_Schedule_Header (Schedule, Buf, Last);
      Write_Chunk (File, Buf (1 .. Last));

      for VI in 1 .. Schedule.Voice_Count loop
         Format_Voice_Header (Schedule.Voices (VI), Buf, Last);
         Write_Chunk (File, Buf (1 .. Last));

         for EI in 1 .. Schedule.Voices (VI).Entry_Count loop
            Format_Entry
              (Parent_Id => Schedule.Voices (VI).Id,
               Item      => Schedule.Voices (VI).Entries (EI),
               Buf       => Buf,
               Last      => Last);
            Write_Chunk (File, Buf (1 .. Last));
         end loop;

         Write_Chunk (File, "</entries>" & LF & "</voice>" & LF);
      end loop;

      Write_Chunk (File, "</schedule>" & LF);
      Close (File);
      Success := True;
   exception
      when others =>
         if Is_Open (File) then
            Close (File);
         end if;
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
      Success     : out Boolean)
   is
      use Ada.Streams.Stream_IO;
      use Interfaces;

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

      Create (File, Out_File, Path);
      declare
         Header : constant Byte_Array := Make_Wav_Header (Plan.Total_Frames);
      begin
         Write_Raw_Bytes (File, Header, Header'Length);
      end;

      Init_Synth (State);
      loop
         exit when State.Frame_Pos >= Plan.Total_Frames;
         Render_Wav_Chunk (Preset, Plan, State, Chunk_Buf, Byte_Count);
         exit when Byte_Count = 0;
         Write_Raw_Bytes (File, Chunk_Buf, Byte_Count);
      end loop;

      Close (File);
      Success := True;
   exception
      when others =>
         if Is_Open (File) then
            Close (File);
         end if;
         Success := False;
   end Write_Wav_File;

end Bwg_File_IO;
