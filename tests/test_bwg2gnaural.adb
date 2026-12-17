pragma SPARK_Mode (Off);

with Ada.Command_Line;
with Ada.Directories;
with Ada.Streams;
with Ada.Streams.Stream_IO;
with Ada.Strings.Fixed;
with Ada.Strings.Unbounded; use Ada.Strings.Unbounded;
with Ada.Text_IO;           use Ada.Text_IO;
with Ada.Unchecked_Deallocation;
with Interfaces;            use Interfaces;
with Bwg_App_Common;        use Bwg_App_Common;
with Bwg_Batch_Pool;        use Bwg_Batch_Pool;
with Bwg_Curve_Math;        use Bwg_Curve_Math;
with Bwg_File_IO;           use Bwg_File_IO;
with Bwg_Parser;            use Bwg_Parser;
with Bwg_Types;             use Bwg_Types;
with Bwg_Wav_Synth;         use Bwg_Wav_Synth;
with Gnaural_Converter;     use Gnaural_Converter;
with Gnaural_Xml;           use Gnaural_Xml;

procedure Test_Bwg2Gnaural is

   type Preset_Access   is access Bwg_Preset;
   type Schedule_Access is access Gnaural_Schedule;
   procedure Free_Preset is new Ada.Unchecked_Deallocation (Bwg_Preset, Preset_Access);
   procedure Free_Schedule is new Ada.Unchecked_Deallocation (Gnaural_Schedule, Schedule_Access);

   Passed : Natural := 0;
   Failed : Natural := 0;

   procedure Check (Cond : Boolean; Label : String) is
   begin
      if Cond then
         Passed := Passed + 1;
      else
         Failed := Failed + 1;
         Put_Line (Standard_Error, "FAIL: " & Label);
      end if;
   end Check;

   function Make_Name (S : String) return Bounded_Name is
      R : Bounded_Name;
   begin
      R.Len := Natural'Min (S'Length, Max_Name_Len);
      for I in 1 .. R.Len loop
         R.Data (I) := S (S'First + I - 1);
      end loop;
      return R;
   end Make_Name;

   function Make_Const_Curve (Val : I32; Split : Boolean := False) return Bwg_Curve is
      C : Bwg_Curve;
   begin
      C.Count      := 2;
      C.Split_LR   := Split;
      C.Points (1) := (Value => Val, X => 0, Shape => 10);
      C.Points (2) := (Value => Val, X => 10_000, Shape => 10);
      return C;
   end Make_Const_Curve;

   procedure Put_U32 (Buf : in out Byte_Array; Pos : Natural; Val : U32) is
   begin
      Buf (Pos)     := Byte (Val and 16#FF#);
      Buf (Pos + 1) := Byte (Shift_Right (Val, 8) and 16#FF#);
      Buf (Pos + 2) := Byte (Shift_Right (Val, 16) and 16#FF#);
      Buf (Pos + 3) := Byte (Shift_Right (Val, 24) and 16#FF#);
   end Put_U32;

   procedure Put_U16 (Buf : in out Byte_Array; Pos : Natural; Val : Unsigned_16) is
   begin
      Buf (Pos)     := Byte (Val and 16#FF#);
      Buf (Pos + 1) := Byte (Shift_Right (Val, 8) and 16#FF#);
   end Put_U16;

   --  Build a minimal valid V3 .bwg binary buffer (optionally CRLF-stripped 0x87 header,
   --  with a deleted tombstone record ahead of an active preset containing 1 stage & 1 voice).
   function Build_Synthetic_V3_Bwg (Crlf_Stripped : Boolean) return Byte_Array_Access is
      Magic        : constant String  := "BrainWave Generator File";
      Hdr_Size     : constant Natural := (if Crlf_Stripped then 135 else 136);
      Tomb_Len     : constant Natural := 16;
      Struct_Size  : constant Natural := 16#66C#;
      Desc         : constant String  := "Test Desc" & Character'Val (0);
      N_Curves     : constant Natural := 36 + 14;  --  1 voice
      Curve_Bytes  : constant Natural := 24 + 2 * 8;  --  2 points per curve
      Rec_Body_Len : constant Natural := Struct_Size + Desc'Length + N_Curves * Curve_Bytes;
      Total_Bytes  : constant Natural := Hdr_Size + Tomb_Len + Rec_Body_Len;
      Data         : constant Byte_Array_Access := new Byte_Array (0 .. Total_Bytes - 1);
      Pos          : Natural;
   begin
      Data.all := [others => 0];
      for I in Magic'Range loop
         Data (I - Magic'First) := Character'Pos (Magic (I));
      end loop;

      if Crlf_Stripped then
         Put_U32 (Data.all, 16#7F#, 3);
         Put_U32 (Data.all, 16#83#, 301);
      else
         Put_U32 (Data.all, 16#80#, 3);
         Put_U32 (Data.all, 16#84#, 301);
      end if;

      --  Deleted tombstone record
      Pos := Hdr_Size;
      Put_U32 (Data.all, Pos, U32 (Tomb_Len));
      Data (Pos + 4) := 1;
      Pos := Pos + Tomb_Len;

      --  Active preset record (simulate CRLF-stripped Rec_Len mismatch by +4 bytes)
      Put_U32 (Data.all, Pos, U32 (Rec_Body_Len + (if Crlf_Stripped then 4 else 0)));
      Data (Pos + 4) := 0;

      declare
         P_Name : constant String := "SynthTest";
      begin
         for I in P_Name'Range loop
            Data (Pos + 5 + (I - P_Name'First)) := Character'Pos (P_Name (I));
         end loop;
      end;

      Data (Pos + 16#498#) := 1;  --  1 stage
      Put_U32 (Data.all, Pos + 16#49C#, Bg_Id_None);

      --  Stage 1 metadata at +0x114: Num_Voices=1, Dur=5 centimin (3 s), Repeat=1
      Data (Pos + 16#114# + 4) := 1;
      Put_U32 (Data.all, Pos + 16#114# + 8, 5);
      Put_U32 (Data.all, Pos + 16#114# + 12, 1);

      --  Description
      declare
         Cur : Natural := Pos + Struct_Size;
      begin
         for I in Desc'Range loop
            Data (Cur) := Character'Pos (Desc (I));
            Cur := Cur + 1;
         end loop;

         --  Write 50 valid V3 curves (36 global + 14 voice 1)
         for C in 0 .. N_Curves - 1 loop
            Data (Cur) := 2;  --  2 points
            declare
               Val0 : U32 := 0;
               Val1 : U32 := 0;
               X0   : Unsigned_16 := 0;
               X1   : Unsigned_16 := 10_000;
            begin
               if C = 36 then      --  Beat_Freq = 10_000 mHz (10 Hz)
                  Val0 := 10_000;
                  Val1 := 10_000;
               elsif C = 37 then   --  Pitch_Left = 20_000 cHz (200 Hz)
                  Val0 := 20_000;
                  Val1 := 20_000;
               elsif C = 39 or else C = 40 then  --  Vol_L / Vol_R = 8000 bps
                  Val0 := 8_000;
                  Val1 := 8_000;
               elsif C = 5 or else C = 6 then    --  Noise vol = 2000 bps
                  Val0 := 2_000;
                  Val1 := 2_000;
                  --  Test unsorted X clamping on noise curve
                  X0 := 5_000;
                  X1 := 2_000;
               end if;
               Put_U32 (Data.all, Cur + 24, Val0);
               Put_U16 (Data.all, Cur + 28, X0);
               Data (Cur + 30) := 10;

               Put_U32 (Data.all, Cur + 32, Val1);
               Put_U16 (Data.all, Cur + 36, X1);
               Data (Cur + 38) := 10;
            end;
            Cur := Cur + Curve_Bytes;
         end loop;
      end;

      return Data;
   end Build_Synthetic_V3_Bwg;

   procedure Test_Curve_Math is
      C : Bwg_Curve;
   begin
      C.Count      := 2;
      C.Points (1) := (Value => 100, X => 0, Shape => 10);
      C.Points (2) := (Value => 300, X => 10_000, Shape => 10);
      Check (Eval_Curve (C, 0) = 100, "Eval_Curve start");
      Check (Eval_Curve (C, 5_000) = 200, "Eval_Curve linear midpoint");
      Check (Eval_Curve (C, 10_000) = 300, "Eval_Curve end");

      --  Check monotonic shape table endpoints across all 21 shapes
      for Sh in Curve_Shape loop
         Check (Shape_Table (Sh, 0) = 0 and then Shape_Table (Sh, 20) = 100,
                "Shape_Table endpoints");
      end loop;

      Check (Clamp_Volume (I64'First) = 0 and then Clamp_Volume (I64'Last) = 10_000,
             "Clamp_Volume extremes");
      Check (Clamp_Base_Freq (-5) = 0 and then Clamp_Base_Freq (I64'Last) = 20_000_000,
             "Clamp_Base_Freq extremes");
      Check (Clamp_Beat_Freq (I64'First) = -20_000_000 and then Clamp_Beat_Freq (I64'Last) = 20_000_000,
             "Clamp_Beat_Freq extremes");
   end Test_Curve_Math;

   procedure Test_Parser is
      Std_Data  : Byte_Array_Access := Build_Synthetic_V3_Bwg (Crlf_Stripped => False);
      Crlf_Data : Byte_Array_Access := Build_Synthetic_V3_Bwg (Crlf_Stripped => True);
      Hdr       : Bwg_Header;
      Cat       : Preset_Catalog;
      St        : Parse_Status;
      Preset_P  : Preset_Access := new Bwg_Preset;
      Next_Off  : Natural;
      Short_Buf : constant Byte_Array (0 .. 10) := [others => 0];
   begin
      Parse_Header (Short_Buf, Hdr, St);
      Check (St = Status_Too_Short, "Short buffer rejected");

      Parse_Header (Std_Data.all, Hdr, St);
      Check (St = Status_Ok and then not Hdr.Crlf_Stripped and then Hdr.Header_Size = 136,
             "V3 standard header parsed");
      Scan_Presets (Std_Data.all, Hdr, Cat, St);
      Check (St = Status_Ok and then Cat.Count = 1 and then not Cat.Truncated,
             "V3 standard scan skips tombstone");

      Parse_Preset (Std_Data.all, Hdr, Cat.Items (1).Offset, Preset_P.all, Next_Off, St);
      Check (St = Status_Ok and then Preset_P.Num_Stages = 1, "V3 preset parsed");
      Check (Preset_P.Stages (1).Noise_Vol_Left.Points (2).X >=
             Preset_P.Stages (1).Noise_Vol_Left.Points (1).X,
             "Unsorted curve X clamped monotonically");

      --  CRLF-stripped scan must succeed cleanly via O(1)-stack Skip_Preset_Record
      Parse_Header (Crlf_Data.all, Hdr, St);
      Check (St = Status_Ok and then Hdr.Crlf_Stripped and then Hdr.Header_Size = 135,
             "V3 CRLF-stripped header parsed");
      Scan_Presets (Crlf_Data.all, Hdr, Cat, St);
      Check (St = Status_Ok and then Cat.Count = 1,
             "V3 CRLF-stripped Scan_Presets succeeds without stack overflow");

      Free_Preset (Preset_P);
      Free_Bytes (Std_Data);
      Free_Bytes (Crlf_Data);
   end Test_Parser;

   procedure Test_Converter_And_Xml is
      Preset_P   : Preset_Access   := new Bwg_Preset;
      Schedule_P : Schedule_Access := new Gnaural_Schedule;
      C_St       : Convert_Status;
      E_Buf      : Entry_Buffer;
      E_Last     : Entry_Length;
      H_Buf      : Xml_Buffer;
      H_Last     : Xml_Length;
      Out_Name   : Bounded_Name;
   begin
      Preset_P.Name       := Make_Name ("SplitPolarity");
      Preset_P.Num_Stages := 2;
      for S in 1 .. 2 loop
         Preset_P.Stages (S).Num_Voices        := 1;
         Preset_P.Stages (S).Duration_Centimin := 10;   --  6 s
         Preset_P.Stages (S).Repeat_Count      := 500;  --  exceeds multi-stage unroll cap 200
         Preset_P.Stages (S).Voices (1).Pitch_Left  := Make_Const_Curve (20_500, Split => True);
         Preset_P.Stages (S).Voices (1).Pitch_Right := Make_Const_Curve (19_500, Split => False);
         Preset_P.Stages (S).Voices (1).Vol_Left    := Make_Const_Curve (8_000);
         Preset_P.Stages (S).Voices (1).Vol_Right   := Make_Const_Curve (8_000);
      end loop;

      Convert_Preset (Preset_P.all, Normalize_Volume => True, Schedule => Schedule_P.all, Status => C_St);
      Check (C_St = Convert_Ok, "Split_LR Convert_Preset succeeded");
      Check (Schedule_P.Voices (1).Entries (1).Base_Freq_MHz = 200_000,
             "Split_LR Base_Freq = (L+R)/2 = 200 Hz");
      Check (Schedule_P.Voices (1).Entries (1).Beat_Freq_MHz = 10_000,
             "Split_LR Beat_Freq = L - R = +10 Hz (matches Gnaural + WAV synth)");
      Check (Preset_Duration_Ms (Preset_P.all, For_Gnaural_Schedule => True) = Schedule_P.Total_Time_Ms,
             "For_Gnaural_Schedule duration matches exported Schedule.Total_Time_Ms");

      --  Compact 256-byte Format_Entry
      Format_Entry (0, Schedule_P.Voices (1).Entries (1), E_Buf, E_Last);
      Check (E_Last > 20 and then E_Last < Max_Entry_Chunk,
             "Format_Entry fits 256-byte buffer without saturation");

      --  CP-1252 XML escaping (0x85 ellipsis -> &#8230;, 0x97 em-dash -> &#8212;)
      Schedule_P.Title := Make_Name ("A" & Character'Val (16#97#) & "B" & Character'Val (16#85#));
      Format_Schedule_Header (Schedule_P.all, H_Buf, H_Last);
      Check (Ada.Strings.Fixed.Index (H_Buf (1 .. H_Last), "&#8212;") > 0
             and then Ada.Strings.Fixed.Index (H_Buf (1 .. H_Last), "&#8230;") > 0,
             "CP-1252 bytes 128..159 XML-escaped to Unicode code points");

      --  Windows reserved filenames & stem length cap
      Sanitize_Filename (Make_Name ("CON"), Out_Name);
      Check (Out_Name.Data (1 .. Out_Name.Len) = "preset_CON", "CON reserved name guarded");
      Sanitize_Filename (Make_Name ("nul"), Out_Name);
      Check (Out_Name.Data (1 .. Out_Name.Len) = "preset_nul", "nul reserved name guarded");
      Sanitize_Filename (Make_Name ("COM1"), Out_Name);
      Check (Out_Name.Data (1 .. Out_Name.Len) = "preset_COM1", "COM1 reserved name guarded");
      Sanitize_Filename (Make_Name ([1 .. 200 => 'a']), Out_Name);
      Check (Out_Name.Len = Max_Safe_Stem, "Long filename stem capped at Max_Safe_Stem");

      Free_Preset (Preset_P);
      Free_Schedule (Schedule_P);
   end Test_Converter_And_Xml;

   procedure Test_Wav_Synth_Dsp is
      Preset_P : Preset_Access := new Bwg_Preset;
      Plan     : Wav_Render_Plan;
      State    : Synth_State;
      Buf      : Byte_Array (0 .. Chunk_Max_Bytes - 1);
      Got_B    : Natural;
      Sum_L    : I64 := 0;
      Max_Abs  : I64 := 0;
      Frames   : I64 := 0;
   begin
      Preset_P.Name       := Make_Name ("DspCheck");
      Preset_P.Num_Stages := 2;
      Preset_P.Bg_Id      := Bg_Id_Wav;
      Preset_P.Bg_Name    := Make_Name ("ocean.wav");

      --  Stage 1: 1 voice + narrow off-grid volume spike at X=313 + active bg WAV
      Preset_P.Stages (1).Num_Voices        := 1;
      Preset_P.Stages (1).Duration_Centimin := 1;  --  0.6 s = 26,460 frames (not multiple of 64!)
      Preset_P.Stages (1).Repeat_Count      := 1;
      Preset_P.Stages (1).Bg_Vol_Left       := Make_Const_Curve (5_000);
      Preset_P.Stages (1).Voices (1).Pitch_Left := Make_Const_Curve (20_000);
      Preset_P.Stages (1).Voices (1).Beat_Freq  := Make_Const_Curve (10_000);
      Preset_P.Stages (1).Voices (1).Vol_Left.Count := 3;
      Preset_P.Stages (1).Voices (1).Vol_Left.Points (1) := (Value => 2_000, X => 0, Shape => 10);
      Preset_P.Stages (1).Voices (1).Vol_Left.Points (2) := (Value => 9_500, X => 313, Shape => 10);
      Preset_P.Stages (1).Voices (1).Vol_Left.Points (3) := (Value => 2_000, X => 10_000, Shape => 10);
      Preset_P.Stages (1).Voices (1).Vol_Right := Preset_P.Stages (1).Voices (1).Vol_Left;
      Preset_P.Stages (1).Noise_Vol_Left  := Make_Const_Curve (6_000);
      Preset_P.Stages (1).Noise_Vol_Right := Make_Const_Curve (6_000);

      --  Stage 2: silent noise followed by stage 2 tone (checks stage-boundary clamping)
      Preset_P.Stages (2).Num_Voices        := 1;
      Preset_P.Stages (2).Duration_Centimin := 1;
      Preset_P.Stages (2).Repeat_Count      := 1;
      Preset_P.Stages (2).Voices (1).Pitch_Left := Make_Const_Curve (30_000);
      Preset_P.Stages (2).Voices (1).Beat_Freq  := Make_Const_Curve (0);
      Preset_P.Stages (2).Voices (1).Vol_Left   := Make_Const_Curve (5_000);
      Preset_P.Stages (2).Voices (1).Vol_Right  := Make_Const_Curve (5_000);

      Plan_Wav_Render (Preset_P.all, Normalize => True, Max_Seconds => 0, Plan => Plan);
      Check (Plan.Status = Wav_Ok, "Plan_Wav_Render succeeded");
      Check (Plan.Has_Unrendered_Bg_Wav, "Plan_Wav_Render flags unrendered background WAV");
      --  Off-grid spike 9_500 + noise 6_000 = 15_500 must be captured by peak scanner
      Check (Plan.Norm_Denom_Bps >= 15_500, "Peak scanner catches off-grid spike at X=313");

      declare
         Hdr : constant Byte_Array := Make_Wav_Header (Plan.Total_Frames);
      begin
         Check (Hdr (0) = Character'Pos ('R') and then Hdr (8) = Character'Pos ('W')
                and then Hdr (36) = Character'Pos ('d'),
                "RIFF/WAVE header tags valid");
      end;

      Init_Synth (State);
      while State.Frame_Pos < Plan.Total_Frames loop
         Render_Wav_Chunk (Preset_P.all, Plan, State, Buf, Got_B);
         exit when Got_B = 0;
         for F in 0 .. (Got_B / 4) - 1 loop
            declare
               Lo : constant Unsigned_16 := Unsigned_16 (Buf (F * 4));
               Hi : constant Unsigned_16 := Unsigned_16 (Buf (F * 4 + 1));
               U  : constant Unsigned_16 := Lo or Shift_Left (Hi, 8);
               S  : constant I64 := (if U >= 32_768 then I64 (U) - 65_536 else I64 (U));
            begin
               Sum_L   := Sum_L + S;
               Max_Abs := (if abs S > Max_Abs then abs S else Max_Abs);
               Frames  := Frames + 1;
            end;
         end loop;
      end loop;

      Check (Frames = Plan.Total_Frames, "Rendered exact frame count across stage boundary");
      Check (Max_Abs > 1_000 and then Max_Abs <= 32_767, "Synthesized audio is non-silent and unclipped");
      Check (abs (Sum_L / Frames) < 300, "Dithered audio has near-zero DC bias");
      --  Stage 2 has silent noise -> noise filter state must have been reset to 0
      Check (State.Pink_L0 = 0 and then State.Brown_L = 0, "Noise filter state reset during silence");

      Free_Preset (Preset_P);
   end Test_Wav_Synth_Dsp;

   protected type Atomic_Counter is
      procedure Bump (Done_Flag : Boolean);
      function Count return Natural;
      function Is_Finished return Boolean;
   private
      N   : Natural := 0;
      Fin : Boolean := False;
   end Atomic_Counter;

   protected body Atomic_Counter is
      procedure Bump (Done_Flag : Boolean) is
      begin
         N := N + 1;
         if Done_Flag then
            Fin := True;
         end if;
      end Bump;

      function Count return Natural is (N);
      function Is_Finished return Boolean is (Fin);
   end Atomic_Counter;

   type Counting_Listener is limited new Batch_Listener with record
      Counter : Atomic_Counter;
   end record;

   overriding procedure On_Batch_Event
     (Self  : in out Counting_Listener;
      Event : Batch_Snapshot)
   is
   begin
      Self.Counter.Bump (Event.Is_Finished);
   end On_Batch_Event;

   type Raising_Listener is limited new Batch_Listener with null record;

   overriding procedure On_Batch_Event
     (Self  : in out Raising_Listener;
      Event : Batch_Snapshot);

   overriding procedure On_Batch_Event
     (Self  : in out Raising_Listener;
      Event : Batch_Snapshot)
   is
      pragma Unreferenced (Self, Event);
   begin
      raise Program_Error with "simulated listener fault";
   end On_Batch_Event;

   procedure Test_IO_And_Batch_Pool is
      Tmp_Dir : constant String := "tests/tmp_verify_out";
   begin
      if Ada.Directories.Exists (Tmp_Dir) then
         Ada.Directories.Delete_Tree (Tmp_Dir);
      end if;
      Ada.Directories.Create_Path (Tmp_Dir);

      --  1. Stream-read a 3.5 MiB binary file (verifies zero Storage_Error stack overflow)
      declare
         use Ada.Streams;
         use Ada.Streams.Stream_IO;
         Big_Path : constant String  := Tmp_Dir & "/large_3_5mb.bin";
         Big_Size : constant Natural := 3_500_000;
         F        : Ada.Streams.Stream_IO.File_Type;
         Chunk    : Stream_Element_Array (1 .. 65_536);
         Rem_B    : Natural := Big_Size;
         Read_Buf : Byte_Array_Access := null;
         Ok       : Boolean := False;
      begin
         for I in Chunk'Range loop
            Chunk (I) := Stream_Element (Natural (I) mod 251);
         end loop;
         Create (F, Out_File, Big_Path);
         while Rem_B > 0 loop
            declare
               N : constant Stream_Element_Offset :=
                 Stream_Element_Offset (Natural'Min (Rem_B, 65_536));
            begin
               Write (F, Chunk (1 .. N));
               Rem_B := Rem_B - Natural (N);
            end;
         end loop;
         Close (F);

         Read_File_Bytes (Big_Path, Read_Buf, Ok);
         Check (Ok and then Read_Buf /= null and then Read_Buf'Length = Big_Size,
                "Read_File_Bytes streams 3.5 MiB file without stack overflow");
         if Read_Buf /= null then
            Check (Read_Buf (0) = 1 and then Read_Buf (65_535) = Byte (65_536 mod 251),
                   "Streamed 3.5 MiB bytes match written data");
            Free_Bytes (Read_Buf);
         end if;
      end;

      --  2. Cooperative cancellation on Write_Wav_File leaves no .bwgtmp or partial .wav
      declare
         Preset_P : Preset_Access := new Bwg_Preset;
         Token    : aliased Cancel_Token;
         Plan     : Wav_Render_Plan;
         Ok       : Boolean;
         Out_Wav  : constant String := Tmp_Dir & "/cancelled.wav";
      begin
         Preset_P.Num_Stages := 1;
         Preset_P.Stages (1).Num_Voices := 1;
         Preset_P.Stages (1).Duration_Centimin := 100;
         Preset_P.Stages (1).Voices (1).Pitch_Left := Make_Const_Curve (20_000);
         Preset_P.Stages (1).Voices (1).Vol_Left   := Make_Const_Curve (8_000);
         Token.Request_Cancel;
         Write_Wav_File (Out_Wav, Preset_P.all, True, 0, Plan, Ok, Token'Unchecked_Access);
         Check (not Ok and then not Ada.Directories.Exists (Out_Wav)
                and then not Ada.Directories.Exists (Out_Wav & ".bwgtmp"),
                "Cancelled Write_Wav_File cleans up temp file and leaves no partial output");
         Free_Preset (Preset_P);
      end;

      --  3. Multi-worker parallel batch conversion + listener delivery
      declare
         Bwg_Data : Byte_Array_Access := Build_Synthetic_V3_Bwg (Crlf_Stripped => False);
         Hdr      : Bwg_Header;
         Cat      : Preset_Catalog;
         St       : Parse_Status;
         Jobs     : Job_Vectors.Vector;
         Listener : aliased Counting_Listener;
         Run      : Batch_Run_Access;
         Final    : Batch_Snapshot;
      begin
         Parse_Header (Bwg_Data.all, Hdr, St);
         Scan_Presets (Bwg_Data.all, Hdr, Cat, St);

         for I in 1 .. 6 loop
            declare
               Is_Wav : constant Boolean := (I mod 2 = 0);
               Ext    : constant String  := (if Is_Wav then ".wav" else ".gnaural");
               Path   : constant String  := Tmp_Dir & "/job_" & Pad2 (I) & Ext;
            begin
               Jobs.Append
                 (Batch_Job'
                    (Bytes         => Bwg_Data,
                     Header        => Hdr,
                     Preset_Offset => Cat.Items (1).Offset,
                     Out_Path      => To_Unbounded_String (Path),
                     Out_Dir       => To_Unbounded_String (Tmp_Dir),
                     Fmt           => (if Is_Wav then Fmt_Wav else Fmt_Gnaural),
                     Normalize     => True,
                     Max_Seconds   => 2));
            end;
         end loop;

         Run := Start_Batch (Jobs => Jobs, Listener => Listener'Unchecked_Access, Max_Workers => 3);
         Wait_And_Destroy (Run, Final);

         if not (Final.Is_Finished and then Final.Succeeded = 6 and then Final.Failed = 0) then
            Put_Line (Standard_Error,
                      "  Batch debug: done=" & Natural'Image (Final.Done)
                      & " ok=" & Natural'Image (Final.Succeeded)
                      & " fail=" & Natural'Image (Final.Failed)
                      & " err=" & To_String (Final.Last_Error));
         end if;
         Check (Final.Is_Finished and then Final.Succeeded = 6 and then Final.Failed = 0,
                "Parallel 3-worker batch pool completes 6 mixed Gnaural/WAV jobs cleanly");
         Check (Listener.Counter.Is_Finished and then Listener.Counter.Count >= 6,
                "Tagged Batch_Listener receives progress and finish notifications");
         Free_Bytes (Bwg_Data);
      end;

      --  4. F-01: Case-insensitive output path deduplication
      declare
         Seen : Unbounded_String := Null_Unbounded_String;
         P1   : constant String  := Deduplicate_Output_Path (Tmp_Dir, "Relax", "gnaural", Seen);
         P2   : constant String  := Deduplicate_Output_Path (Tmp_Dir, "relax", "gnaural", Seen);
         P3   : constant String  := Deduplicate_Output_Path (Tmp_Dir, "RELAX", "gnaural", Seen);
      begin
         Check (not Paths_Equal_Windows (P1, P2) and then not Paths_Equal_Windows (P2, P3)
                and then Ada.Strings.Fixed.Index (P2, "_2.gnaural") > 0
                and then Ada.Strings.Fixed.Index (P3, "_3.gnaural") > 0,
                "Deduplicate_Output_Path prevents case-insensitive output path collisions");
      end;

      --  5. F-02: Invalid directory path in Ensure_Dir_Exists releases Dir_Mutex without deadlock
      declare
         Ok1 : Boolean := True;
         Ok2 : Boolean := True;
         Ok3 : Boolean := False;
      begin
         Ensure_Dir_Exists (Tmp_Dir & "/bad<invalid>dir", Ok1);
         Ensure_Dir_Exists (Tmp_Dir & "/bad<invalid>dir", Ok2);
         Ensure_Dir_Exists (Tmp_Dir & "/valid_subdir", Ok3);
         Check (not Ok1 and then not Ok2 and then Ok3
                and then Ada.Directories.Exists (Tmp_Dir & "/valid_subdir"),
                "Ensure_Dir_Exists releases Dir_Mutex after Name_Error without deadlock");
      end;

      --  6. F-06 & F-07: Faulting listener does not wedge worker exit + atomic overwrite succeeds
      declare
         Bwg_Data : Byte_Array_Access := Build_Synthetic_V3_Bwg (Crlf_Stripped => False);
         Hdr      : Bwg_Header;
         Cat      : Preset_Catalog;
         St       : Parse_Status;
         Jobs     : Job_Vectors.Vector;
         Bad_List : aliased Raising_Listener;
         Run      : Batch_Run_Access;
         Final    : Batch_Snapshot;
         Same_Out : constant String := Tmp_Dir & "/atomic_target.gnaural";
      begin
         Parse_Header (Bwg_Data.all, Hdr, St);
         Scan_Presets (Bwg_Data.all, Hdr, Cat, St);
         for I in 1 .. 4 loop
            Jobs.Append
              (Batch_Job'
                 (Bytes         => Bwg_Data,
                  Header        => Hdr,
                  Preset_Offset => Cat.Items (1).Offset,
                  Out_Path      => To_Unbounded_String (Same_Out),
                  Out_Dir       => To_Unbounded_String (Tmp_Dir),
                  Fmt           => Fmt_Gnaural,
                  Normalize     => True,
                  Max_Seconds   => 1));
         end loop;
         Run := Start_Batch (Jobs => Jobs, Listener => Bad_List'Unchecked_Access, Max_Workers => 999);
         Wait_And_Destroy (Run, Final);
         Check (Final.Is_Finished and then Final.Done = 4 and then Ada.Directories.Exists (Same_Out),
                "Faulting listener and concurrent atomic MoveFileExW complete cleanly without wedge");
         Free_Bytes (Bwg_Data);
      end;

      Ada.Directories.Delete_Tree (Tmp_Dir);
   end Test_IO_And_Batch_Pool;

begin
   Test_Curve_Math;
   Test_Parser;
   Test_Converter_And_Xml;
   Test_Wav_Synth_Dsp;
   Test_IO_And_Batch_Pool;

   Put_Line ("Tests passed:" & Natural'Image (Passed) & ", failed:" & Natural'Image (Failed));
   if Failed > 0 then
      Ada.Command_Line.Set_Exit_Status (Ada.Command_Line.Failure);
   end if;
end Test_Bwg2Gnaural;
