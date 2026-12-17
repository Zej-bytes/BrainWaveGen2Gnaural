pragma SPARK_Mode (On);

with Bwg_Types; use Bwg_Types;

package Bwg_Wav_Synth is

   use type I32;
   use type I64;

   Sample_Rate_Hz           : constant := 44_100;
   Frames_Per_Centimin      : constant := 26_460;   --  0.01 min = 0.6 s at 44,100 Hz
   Max_Wav_Seconds          : constant := 10_800;   --  3 hours (~1.905 GB < 2 GiB RIFF cap)
   Default_Loop_Cap_Seconds : constant := 600;      --  10 min default cap for Repeat >= 100
   Wav_Header_Size          : constant := 44;
   Chunk_Max_Frames         : constant := 4_096;
   Chunk_Max_Bytes          : constant := Chunk_Max_Frames * 4;
   Max_Wav_Frames           : constant := Max_Wav_Seconds * Sample_Rate_Hz;
   Max_Single_Pass_Frames   : constant := 1_000_000 * Frames_Per_Centimin;

   subtype Max_Frames_T  is I64 range 0 .. Max_Wav_Frames;
   subtype Single_Pass_T is I64 range 1 .. Max_Single_Pass_Frames;
   subtype Norm_Denom_T  is I64 range 10_000 .. 110_000;

   type Wav_Status is
     (Wav_Ok,
      Wav_No_Stages,
      Wav_Zero_Duration);

   type Stage_Span is record
      Stage_Idx          : Stage_Index   := 1;
      Start_Frame        : Max_Frames_T  := 0;
      Single_Pass_Frames : Single_Pass_T := 1;
      End_Frame          : Max_Frames_T  := 0;
   end record;

   type Stage_Span_Array is array (Stage_Index) of Stage_Span;

   type Wav_Render_Plan is record
      Status                : Wav_Status   := Wav_No_Stages;
      Num_Stages            : Stage_Count  := 0;
      Total_Frames          : Max_Frames_T := 0;
      Norm_Denom_Bps        : Norm_Denom_T := 10_000;
      Was_Capped            : Boolean      := False;
      Has_Unrendered_Bg_Wav : Boolean      := False;
      Natural_Seconds       : Natural      := 0;
      Spans                 : Stage_Span_Array;
   end record;

   type Voice_Phase_Array is array (Voice_Index) of U32;
   subtype Dither_Prev_T is I32 range -16_384 .. 16_383;

   type Synth_State is record
      Frame_Pos     : Max_Frames_T      := 0;
      Cur_Stage     : Stage_Index       := 1;
      Tone_Phase_L  : Voice_Phase_Array := [others => 0];
      Tone_Phase_R  : Voice_Phase_Array := [others => 0];
      Tone_Am_L     : Voice_Phase_Array := [others => 0];
      Tone_Am_R     : Voice_Phase_Array := [others => 0];
      Noise_Am_L    : U32               := 0;
      Noise_Am_R    : U32               := 0;
      Rng_L         : U32               := 16#1234_5678#;
      Rng_R         : U32               := 16#9E37_79B9#;
      Dither_Rng_L  : U32               := 16#A5A5_1234#;
      Dither_Rng_R  : U32               := 16#5A5A_4321#;
      Dither_Prev_L : Dither_Prev_T     := 0;
      Dither_Prev_R : Dither_Prev_T     := 0;
      Pink_L0       : I32               := 0;
      Pink_L1       : I32               := 0;
      Pink_L2       : I32               := 0;
      Pink_R0       : I32               := 0;
      Pink_R1       : I32               := 0;
      Pink_R2       : I32               := 0;
      Brown_L       : I32               := 0;
      Brown_R       : I32               := 0;
   end record;

   procedure Plan_Wav_Render
     (Preset      : Bwg_Preset;
      Normalize   : Boolean;
      Max_Seconds : Natural;
      Plan        : out Wav_Render_Plan)
   with Global  => null,
        Depends => (Plan => (Preset, Normalize, Max_Seconds)),
        Post    => (if Plan.Status = Wav_Ok then
                      Plan.Num_Stages = Preset.Num_Stages
                      and then Plan.Num_Stages >= 1
                      and then Plan.Total_Frames > 0
                      and then (if not Normalize then Plan.Norm_Denom_Bps = 10_000));

   procedure Init_Synth
     (State : out Synth_State)
   with Global  => null,
        Depends => (State => null),
        Post    => State.Frame_Pos = 0 and then State.Cur_Stage = 1;

   function Make_Wav_Header (Total_Frames : Max_Frames_T) return Byte_Array
   with Global => null,
        Post   => Make_Wav_Header'Result'First = 0
                  and then Make_Wav_Header'Result'Last = Wav_Header_Size - 1;

   procedure Render_Wav_Chunk
     (Preset     : Bwg_Preset;
      Plan       : Wav_Render_Plan;
      State      : in out Synth_State;
      Buffer     : out Byte_Array;
      Byte_Count : out Natural)
   with Global  => null,
        Depends => (State      => (Preset, Plan, State),
                    Buffer     => (Preset, Plan, State, Buffer),
                    Byte_Count => (Plan, State)),
        Pre     => Plan.Status = Wav_Ok
                   and then Plan.Num_Stages >= 1
                   and then State.Cur_Stage <= Plan.Num_Stages
                   and then Buffer'First = 0
                   and then Buffer'Length >= Chunk_Max_Bytes,
        Post    => State.Cur_Stage <= Plan.Num_Stages
                   and then State.Frame_Pos >= State.Frame_Pos'Old
                   and then Byte_Count <= Chunk_Max_Bytes
                   and then Byte_Count mod 4 = 0
                   and then (if State.Frame_Pos'Old >= Plan.Total_Frames then
                               Byte_Count = 0);

end Bwg_Wav_Synth;
