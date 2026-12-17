pragma SPARK_Mode (On);

with Interfaces;     use Interfaces;
with Bwg_Curve_Math; use Bwg_Curve_Math;

package body Bwg_Wav_Synth is

   subtype Quarter_Idx is Natural range 0 .. 512;
   subtype Sine_Val_T  is I32 range -32_767 .. 32_767;
   subtype Quarter_Val is I32 range 0 .. 32_767;

   Quarter_Sine : constant array (Quarter_Idx) of Quarter_Val :=
     [    0,   101,   201,   302,   402,   503,   603,   704,   804,   905,  1005,  1106,
       1206,  1307,  1407,  1507,  1608,  1708,  1809,  1909,  2009,  2110,  2210,  2310,
       2410,  2511,  2611,  2711,  2811,  2911,  3012,  3112,  3212,  3312,  3412,  3512,
       3612,  3712,  3811,  3911,  4011,  4111,  4210,  4310,  4410,  4509,  4609,  4708,
       4808,  4907,  5007,  5106,  5205,  5305,  5404,  5503,  5602,  5701,  5800,  5899,
       5998,  6096,  6195,  6294,  6393,  6491,  6590,  6688,  6786,  6885,  6983,  7081,
       7179,  7277,  7375,  7473,  7571,  7669,  7767,  7864,  7962,  8059,  8157,  8254,
       8351,  8448,  8545,  8642,  8739,  8836,  8933,  9030,  9126,  9223,  9319,  9416,
       9512,  9608,  9704,  9800,  9896,  9992, 10087, 10183, 10278, 10374, 10469, 10564,
      10659, 10754, 10849, 10944, 11039, 11133, 11228, 11322, 11417, 11511, 11605, 11699,
      11793, 11886, 11980, 12074, 12167, 12260, 12353, 12446, 12539, 12632, 12725, 12817,
      12910, 13002, 13094, 13187, 13279, 13370, 13462, 13554, 13645, 13736, 13828, 13919,
      14010, 14101, 14191, 14282, 14372, 14462, 14553, 14643, 14732, 14822, 14912, 15001,
      15090, 15180, 15269, 15358, 15446, 15535, 15623, 15712, 15800, 15888, 15976, 16063,
      16151, 16238, 16325, 16413, 16499, 16586, 16673, 16759, 16846, 16932, 17018, 17104,
      17189, 17275, 17360, 17445, 17530, 17615, 17700, 17784, 17869, 17953, 18037, 18121,
      18204, 18288, 18371, 18454, 18537, 18620, 18703, 18785, 18868, 18950, 19032, 19113,
      19195, 19276, 19357, 19438, 19519, 19600, 19680, 19761, 19841, 19921, 20000, 20080,
      20159, 20238, 20317, 20396, 20475, 20553, 20631, 20709, 20787, 20865, 20942, 21019,
      21096, 21173, 21250, 21326, 21403, 21479, 21554, 21630, 21705, 21781, 21856, 21930,
      22005, 22079, 22154, 22227, 22301, 22375, 22448, 22521, 22594, 22667, 22739, 22812,
      22884, 22956, 23027, 23099, 23170, 23241, 23311, 23382, 23452, 23522, 23592, 23662,
      23731, 23801, 23870, 23938, 24007, 24075, 24143, 24211, 24279, 24346, 24413, 24480,
      24547, 24613, 24680, 24746, 24811, 24877, 24942, 25007, 25072, 25137, 25201, 25265,
      25329, 25393, 25456, 25519, 25582, 25645, 25708, 25770, 25832, 25893, 25955, 26016,
      26077, 26138, 26198, 26259, 26319, 26378, 26438, 26497, 26556, 26615, 26674, 26732,
      26790, 26848, 26905, 26962, 27019, 27076, 27133, 27189, 27245, 27300, 27356, 27411,
      27466, 27521, 27575, 27629, 27683, 27737, 27790, 27843, 27896, 27949, 28001, 28053,
      28105, 28157, 28208, 28259, 28310, 28360, 28411, 28460, 28510, 28560, 28609, 28658,
      28706, 28755, 28803, 28850, 28898, 28945, 28992, 29039, 29085, 29131, 29177, 29223,
      29268, 29313, 29358, 29403, 29447, 29491, 29534, 29578, 29621, 29664, 29706, 29749,
      29791, 29832, 29874, 29915, 29956, 29997, 30037, 30077, 30117, 30156, 30195, 30234,
      30273, 30311, 30349, 30387, 30424, 30462, 30498, 30535, 30571, 30607, 30643, 30679,
      30714, 30749, 30783, 30818, 30852, 30885, 30919, 30952, 30985, 31017, 31050, 31082,
      31113, 31145, 31176, 31206, 31237, 31267, 31297, 31327, 31356, 31385, 31414, 31442,
      31470, 31498, 31526, 31553, 31580, 31607, 31633, 31659, 31685, 31710, 31736, 31760,
      31785, 31809, 31833, 31857, 31880, 31903, 31926, 31949, 31971, 31993, 32014, 32036,
      32057, 32077, 32098, 32118, 32137, 32157, 32176, 32195, 32213, 32232, 32250, 32267,
      32285, 32302, 32318, 32335, 32351, 32367, 32382, 32397, 32412, 32427, 32441, 32455,
      32469, 32482, 32495, 32508, 32521, 32533, 32545, 32556, 32567, 32578, 32589, 32599,
      32609, 32619, 32628, 32637, 32646, 32655, 32663, 32671, 32678, 32685, 32692, 32699,
      32705, 32711, 32717, 32722, 32728, 32732, 32737, 32741, 32745, 32748, 32752, 32755,
      32757, 32759, 32761, 32763, 32765, 32766, 32766, 32767, 32767];

   subtype Bps_Range  is I64 range 0 .. 10_000;
   subtype Freq_MHz_T is I64 range 0 .. 20_000_000;

   type Bps_Voice_Arr  is array (Voice_Index) of Bps_Range;

   function Clamp_Bps (V : I64) return Bps_Range is
     (if V < 0 then 0 elsif V > 10_000 then 10_000 else V);

   function Clamp_I32 (V : I64) return Sine_Val_T is
     (if V < -32_767 then -32_767 elsif V > 32_767 then 32_767 else I32 (V));

   function Clamp_Freq (V : I64) return Freq_MHz_T is
     (if V < 0 then 0 elsif V > 20_000_000 then 20_000_000 else V);

   function Lookup_Sine_2048 (Idx : Natural) return Sine_Val_T
   with Pre => Idx < 2048
   is
      Q     : constant Natural := Idx / 512;
      Q_Rem : constant Natural := Idx mod 512;
   begin
      case Q is
         when 0 =>
            return Quarter_Sine (Q_Rem);
         when 1 =>
            return Quarter_Sine (512 - Q_Rem);
         when 2 =>
            return -Quarter_Sine (Q_Rem);
         when others =>
            return -Quarter_Sine (512 - Q_Rem);
      end case;
   end Lookup_Sine_2048;

   function Sine_At (Phase : U32) return Sine_Val_T
   with Global => null
   is
      Idx0 : constant Natural := Natural (Shift_Right (Phase, 21));
      Idx1 : constant Natural := (Idx0 + 1) mod 2048;
      Frac : constant I64     := I64 (Shift_Right (Phase, 9) and 16#FFF#);
      S0   : constant I64     := I64 (Lookup_Sine_2048 (Idx0));
      S1   : constant I64     := I64 (Lookup_Sine_2048 (Idx1));
      Val  : constant I64     := S0 + ((S1 - S0) * Frac) / 4_096;
   begin
      return Clamp_I32 (Val);
   end Sine_At;

   subtype Safe_Inc_U32 is U32 range 0 .. 2_147_483_647;

   function Freq_To_Inc (Freq_MHz : Freq_MHz_T) return Safe_Inc_U32
   with Global => null
   is
      --  Max Freq_MHz = 20_000_000 -> Tmp <= 1_947_830_973 < 2_147_483_647
      Tmp : constant I64 := (Freq_MHz * 4_294_967_296) / 44_100_000;
   begin
      pragma Assert (Tmp in 0 .. 1_947_830_973);
      return Safe_Inc_U32 (Tmp);
   end Freq_To_Inc;

   function Period_To_Am_Inc (Period_Us : I32) return Safe_Inc_U32
   with Global => null
   is
      P_Clamped : constant I64 :=
        (if Period_Us < 20_000 then 20_000
         elsif Period_Us > 10_000_000 then 10_000_000
         else I64 (Period_Us));
      Freq_MHz : constant Freq_MHz_T := Clamp_Freq (1_000_000_000 / P_Clamped);
   begin
      return Freq_To_Inc (Freq_MHz);
   end Period_To_Am_Inc;

   function Compute_Am_Gain (Depth : Bps_Range; Lfo : Sine_Val_T) return Bps_Range
   with Global => null
   is
   begin
      return Clamp_Bps (10_000 - (Depth * (32_767 - I64 (Lfo))) / 65_534);
   end Compute_Am_Gain;

   function Scale_Bps (A, B : Bps_Range) return Bps_Range
   with Global => null
   is
   begin
      return (A * B) / 10_000;
   end Scale_Bps;

   --  Stateless shifted 32-bit LCG step producing bipolar HP-TPDF dither
   --  in [-32_767, +32_767] (corresponding to [-1.0, +1.0) LSB).
   procedure Step_Hp_Tpdf_Dither
     (Rng    : in out U32;
      Prev_R : in out Dither_Prev_T;
      D_Hp   : out Sine_Val_T)
   with Global  => null,
        Depends => (Rng    => Rng,
                    Prev_R => Rng,
                    D_Hp   => (Rng, Prev_R))
   is
      Next_U : constant U32 := Rng * 1_664_525 + 1_013_904_223;
      Bits   : constant I32 := I32 (Shift_Right (Next_U, 7) and 16#7FFF#);
      R_New  : constant Dither_Prev_T := Bits - 16_384;
      Diff   : constant I64 := I64 (R_New) - I64 (Prev_R);
   begin
      Rng    := Next_U;
      Prev_R := R_New;
      D_Hp   := Clamp_I32 (Diff);
   end Step_Hp_Tpdf_Dither;

   subtype Clamped_Acc_T is I64 range -4_000_000_000 .. 4_000_000_000;
   subtype Denom_T       is I64 range 100_000_000 .. 1_100_000_000;
   subtype Voice_Term_T  is I64 range -327_670_000 .. 327_670_000;

   --  Round-to-nearest fixed-point quantization with bipolar HP-TPDF dither.
   function Quantize_Dithered_16
     (Acc   : Clamped_Acc_T;
      Env   : Bps_Range;
      Denom : Denom_T;
      D_Hp  : Sine_Val_T) return Sine_Val_T
   with Global => null
   is
      Scaled_Acc : constant I64 := Acc * Env;
      Dither_Num : constant I64 := (I64 (D_Hp) * Denom) / 32_768;
      Num        : constant I64 := Scaled_Acc + Dither_Num;
      Half_D     : constant I64 := Denom / 2;
      Rounded    : I64;
   begin
      if Num >= 0 then
         Rounded := (Num + Half_D) / Denom;
      else
         Rounded := -((-Num + Half_D) / Denom);
      end if;
      return Clamp_I32 (Rounded);
   end Quantize_Dithered_16;

   procedure Step_Channel_Noise
     (Rng    : in out U32;
      Pink0  : in out I32;
      Pink1  : in out I32;
      Pink2  : in out I32;
      Brown  : in out I32;
      Smooth : Bps_Range;
      Sample : out Sine_Val_T)
   with Global  => null,
        Depends => (Rng    => Rng,
                    Pink0  => (Rng, Pink0),
                    Pink1  => (Rng, Pink1),
                    Pink2  => (Rng, Pink2),
                    Brown  => (Rng, Brown),
                    Sample => (Rng, Pink0, Pink1, Pink2, Brown, Smooth))
   is
      S     : U32 := (if Rng = 0 then 16#1234_5678# else Rng);
      Raw16 : I64;
      W     : I64;
      P0    : I64;
      P1    : I64;
      P2    : I64;
      Pk    : I64;
      Br    : I64;
      Br_S  : I64;
      Mix   : I64;
   begin
      S := S xor Shift_Left (S, 13);
      S := S xor Shift_Right (S, 17);
      S := S xor Shift_Left (S, 5);
      Rng := (if S = 0 then 16#6D2B_79F5# else S);

      Raw16 := I64 (Shift_Right (Rng, 16) and 16#FFFF#);
      if Raw16 >= 32_768 then
         Raw16 := Raw16 - 65_536;
      end if;
      W := Raw16 / 2;

      --  3-pole Paul-Kellet-inspired pink filter plus high-frequency white shelf
      --  so spectral slope stays near -3 dB/oct above 2 kHz.
      P0 := (I64 (Pink0) * 4_087 + W * 180) / 4_096;
      P1 := (I64 (Pink1) * 3_948 + W * 350) / 4_096;
      P2 := (I64 (Pink2) * 3_190 + W * 700) / 4_096;
      Pink0 := Clamp_I32 (P0);
      Pink1 := Clamp_I32 (P1);
      Pink2 := Clamp_I32 (P2);
      Pk    := I64 (Clamp_I32 (I64 (Pink0) + I64 (Pink1) + I64 (Pink2) + (W * 256) / 4_096));

      Br    := (I64 (Brown) * 4_064 + W * 220) / 4_096;
      Brown := Clamp_I32 (Br);
      Br_S  := I64 (Clamp_I32 (I64 (Brown) * 2));

      if Smooth <= 5_000 then
         Mix := (W * (5_000 - Smooth) + Pk * Smooth) / 5_000;
      else
         declare
            T : constant Bps_Range := Smooth - 5_000;
         begin
            Mix := (Pk * (5_000 - T) + Br_S * T) / 5_000;
         end;
      end if;

      Sample := Clamp_I32 (Mix);
   end Step_Channel_Noise;

   procedure Update_Peak_At_X
     (St           : Bwg_Stage;
      X            : Curve_X;
      Peak_Sum_Bps : in out I64)
   with Global  => null,
        Depends => (Peak_Sum_Bps => (St, X, Peak_Sum_Bps)),
        Pre     => Peak_Sum_Bps in 10_000 .. 110_000,
        Post    => Peak_Sum_Bps in 10_000 .. 110_000
   is
      Sum : I64 := 0;
      NVL : constant Bps_Range := Clamp_Bps (I64 (Eval_Curve (St.Noise_Vol_Left, X)));
      NVR : constant Bps_Range := Clamp_Bps (I64 (Eval_Curve (St.Noise_Vol_Right, X)));
   begin
      Sum := Sum + (if NVL > NVR then NVL else NVR);
      for V in 1 .. St.Num_Voices loop
         pragma Loop_Invariant (Sum >= 0 and then Sum <= 10_000 + I64 (V - 1) * 10_000);
         declare
            VL : constant Bps_Range :=
              Clamp_Bps (I64 (Eval_Curve (St.Voices (V).Vol_Left, X)));
            VR : constant Bps_Range :=
              Clamp_Bps (I64 (Eval_Curve (St.Voices (V).Vol_Right, X)));
         begin
            Sum := Sum + (if VL > VR then VL else VR);
         end;
      end loop;
      if Sum > Peak_Sum_Bps then
         Peak_Sum_Bps := Sum;
      end if;
   end Update_Peak_At_X;

   procedure Sample_Curve_Peaks
     (St           : Bwg_Stage;
      C            : Bwg_Curve;
      Peak_Sum_Bps : in out I64)
   with Global  => null,
        Depends => (Peak_Sum_Bps => (St, C, Peak_Sum_Bps)),
        Pre     => Peak_Sum_Bps in 10_000 .. 110_000,
        Post    => Peak_Sum_Bps in 10_000 .. 110_000
   is
   begin
      for K in 1 .. C.Count loop
         pragma Loop_Invariant (Peak_Sum_Bps in 10_000 .. 110_000);
         Update_Peak_At_X (St, C.Points (K).X, Peak_Sum_Bps);
      end loop;
   end Sample_Curve_Peaks;

   procedure Plan_Wav_Render
     (Preset      : Bwg_Preset;
      Normalize   : Boolean;
      Max_Seconds : Natural;
      Plan        : out Wav_Render_Plan)
   is
      Abs_Max_Frames : constant I64 := I64 (Max_Wav_Seconds) * Sample_Rate_Hz;
      Cursor         : I64 := 0;
      Total_Nat      : I64 := 0;
      Has_Long_Loop  : Boolean := False;
      Peak_Sum_Bps   : I64 := 10_000;
   begin
      Plan :=
        (Status                => Wav_No_Stages,
         Num_Stages            => 0,
         Total_Frames          => 0,
         Norm_Denom_Bps        => 10_000,
         Was_Capped            => False,
         Has_Unrendered_Bg_Wav => False,
         Natural_Seconds       => 0,
         Spans                 => [others => (1, 0, 1, 0)]);

      if Preset.Num_Stages = 0 then
         Plan.Status := Wav_No_Stages;
         return;
      end if;

      for S in 1 .. Preset.Num_Stages loop
         pragma Loop_Invariant (Cursor >= 0 and then Cursor <= Abs_Max_Frames);
         pragma Loop_Invariant (Total_Nat >= 0 and then Total_Nat <= 10_000_000_000_000);
         pragma Loop_Invariant (Peak_Sum_Bps >= 10_000 and then Peak_Sum_Bps <= 110_000);

         declare
            St          : Bwg_Stage renames Preset.Stages (S);
            Rep         : constant I64 :=
              (if St.Repeat_Count = 0 then 1
               elsif St.Repeat_Count > Max_Repeat_Count then I64 (Max_Repeat_Count)
               else I64 (St.Repeat_Count));
            Dur_Cmin    : constant I64 :=
              (if St.Duration_Centimin > 1_000_000 then 1_000_000
               else I64 (St.Duration_Centimin));
            Single_F    : constant I64 := Dur_Cmin * Frames_Per_Centimin;
            Stage_Total : constant I64 := Single_F * Rep;
            End_F       : I64;
         begin
            if St.Repeat_Count >= 100 then
               Has_Long_Loop := True;
            end if;

            if Preset.Bg_Id = Bg_Id_Wav
              and then Preset.Bg_Name.Len > 0
              and then (Curve_Has_Nonzero (St.Bg_Vol_Left)
                        or else Curve_Has_Nonzero (St.Bg_Vol_Right))
            then
               Plan.Has_Unrendered_Bg_Wav := True;
            end if;

            if Total_Nat <= 10_000_000_000_000 - Stage_Total then
               Total_Nat := Total_Nat + Stage_Total;
            else
               Total_Nat := 10_000_000_000_000;
            end if;

            if Single_F > 0 then
               if Cursor <= Abs_Max_Frames - Stage_Total then
                  End_F := Cursor + Stage_Total;
               else
                  End_F := Abs_Max_Frames;
               end if;
               Plan.Spans (S) :=
                 (Stage_Idx          => S,
                  Start_Frame        => Cursor,
                  Single_Pass_Frames => Single_F,
                  End_Frame          => End_F);
               Cursor := End_F;
            else
               Plan.Spans (S) :=
                 (Stage_Idx          => S,
                  Start_Frame        => Cursor,
                  Single_Pass_Frames => 1,
                  End_Frame          => Cursor);
            end if;

            --  Evaluate stage volume sum at uniform grid AND every curve control
            --  point so narrow off-grid volume spikes cannot clip.
            for K in 0 .. 16 loop
               pragma Loop_Invariant (Peak_Sum_Bps in 10_000 .. 110_000);
               Update_Peak_At_X (St, Curve_X (K * 625), Peak_Sum_Bps);
            end loop;

            Sample_Curve_Peaks (St, St.Noise_Vol_Left, Peak_Sum_Bps);
            Sample_Curve_Peaks (St, St.Noise_Vol_Right, Peak_Sum_Bps);
            for V in 1 .. St.Num_Voices loop
               pragma Loop_Invariant (Peak_Sum_Bps in 10_000 .. 110_000);
               Sample_Curve_Peaks (St, St.Voices (V).Vol_Left, Peak_Sum_Bps);
               Sample_Curve_Peaks (St, St.Voices (V).Vol_Right, Peak_Sum_Bps);
            end loop;
         end;
      end loop;

      if Cursor = 0 then
         Plan.Status := Wav_Zero_Duration;
         return;
      end if;

      declare
         Nat_Sec_I64 : constant I64 := Total_Nat / Sample_Rate_Hz;
         Target      : I64 := Cursor;
      begin
         if Nat_Sec_I64 > I64 (Natural'Last) then
            Plan.Natural_Seconds := Natural'Last;
         else
            Plan.Natural_Seconds := Natural (Nat_Sec_I64);
         end if;

         if Max_Seconds > 0 then
            declare
               Req_Sec : constant I64 :=
                 (if Max_Seconds > Max_Wav_Seconds then I64 (Max_Wav_Seconds)
                  else I64 (Max_Seconds));
               Req_F   : constant I64 := Req_Sec * Sample_Rate_Hz;
            begin
               if Req_F < Target then
                  Target := Req_F;
                  Plan.Was_Capped := True;
               end if;
            end;
         elsif Has_Long_Loop then
            declare
               Def_F : constant I64 := I64 (Default_Loop_Cap_Seconds) * Sample_Rate_Hz;
            begin
               if Def_F < Target then
                  Target := Def_F;
                  Plan.Was_Capped := True;
               end if;
            end;
         end if;

         Plan.Num_Stages     := Preset.Num_Stages;
         Plan.Total_Frames   := Max_Frames_T (Target);
         Plan.Norm_Denom_Bps := (if Normalize then Peak_Sum_Bps else 10_000);
         Plan.Status         := Wav_Ok;
      end;
   end Plan_Wav_Render;

   procedure Init_Synth (State : out Synth_State) is
   begin
      State :=
        (Frame_Pos     => 0,
         Cur_Stage     => 1,
         Tone_Phase_L  => [others => 0],
         Tone_Phase_R  => [others => 0],
         Tone_Am_L     => [others => 0],
         Tone_Am_R     => [others => 0],
         Noise_Am_L    => 0,
         Noise_Am_R    => 0,
         Rng_L         => 16#1234_5678#,
         Rng_R         => 16#9E37_79B9#,
         Dither_Rng_L  => 16#A5A5_1234#,
         Dither_Rng_R  => 16#5A5A_4321#,
         Dither_Prev_L => 0,
         Dither_Prev_R => 0,
         Pink_L0       => 0,
         Pink_L1       => 0,
         Pink_L2       => 0,
         Pink_R0       => 0,
         Pink_R1       => 0,
         Pink_R2       => 0,
         Brown_L       => 0,
         Brown_R       => 0);
   end Init_Synth;

   procedure Put_U16_LE (Buf : in out Byte_Array; Pos : Natural; Val : U32)
   with Global  => null,
        Depends => (Buf => (Buf, Pos, Val)),
        Pre     => Pos >= Buf'First and then Pos < Buf'Last
   is
   begin
      Buf (Pos)     := Byte (Val and 16#FF#);
      Buf (Pos + 1) := Byte (Shift_Right (Val, 8) and 16#FF#);
   end Put_U16_LE;

   procedure Put_U32_LE (Buf : in out Byte_Array; Pos : Natural; Val : U32)
   with Global  => null,
        Depends => (Buf => (Buf, Pos, Val)),
        Pre     => Buf'First >= 0 and then Buf'Last >= 3
                   and then Pos >= Buf'First and then Pos <= Buf'Last - 3
   is
   begin
      Buf (Pos)     := Byte (Val and 16#FF#);
      Buf (Pos + 1) := Byte (Shift_Right (Val, 8) and 16#FF#);
      Buf (Pos + 2) := Byte (Shift_Right (Val, 16) and 16#FF#);
      Buf (Pos + 3) := Byte (Shift_Right (Val, 24) and 16#FF#);
   end Put_U32_LE;

   procedure Put_I16_LE (Buf : in out Byte_Array; Pos : Natural; Val : Sine_Val_T)
   with Global  => null,
        Depends => (Buf => (Buf, Pos, Val)),
        Pre     => Pos >= Buf'First and then Pos < Buf'Last
   is
      U : constant U32 :=
        (if Val >= 0 then U32 (Val) else U32 (65_536 + I32 (Val)));
   begin
      Buf (Pos)     := Byte (U and 16#FF#);
      Buf (Pos + 1) := Byte (Shift_Right (U, 8) and 16#FF#);
   end Put_I16_LE;

   function Make_Wav_Header (Total_Frames : Max_Frames_T) return Byte_Array is
      H         : Byte_Array (0 .. Wav_Header_Size - 1) := [others => 0];
      Data_Size : constant U32 := U32 (Total_Frames * 4);
      Riff_Size : constant U32 := 36 + Data_Size;
   begin
      H (0) := Character'Pos ('R');
      H (1) := Character'Pos ('I');
      H (2) := Character'Pos ('F');
      H (3) := Character'Pos ('F');
      Put_U32_LE (H, 4, Riff_Size);

      H (8)  := Character'Pos ('W');
      H (9)  := Character'Pos ('A');
      H (10) := Character'Pos ('V');
      H (11) := Character'Pos ('E');

      H (12) := Character'Pos ('f');
      H (13) := Character'Pos ('m');
      H (14) := Character'Pos ('t');
      H (15) := Character'Pos (' ');
      Put_U32_LE (H, 16, 16);        --  PCM fmt subchunk size
      Put_U16_LE (H, 20, 1);         --  AudioFormat = 1 (PCM)
      Put_U16_LE (H, 22, 2);         --  Stereo
      Put_U32_LE (H, 24, Sample_Rate_Hz);
      Put_U32_LE (H, 28, Sample_Rate_Hz * 4);
      Put_U16_LE (H, 32, 4);         --  BlockAlign
      Put_U16_LE (H, 34, 16);        --  BitsPerSample

      H (36) := Character'Pos ('d');
      H (37) := Character'Pos ('a');
      H (38) := Character'Pos ('t');
      H (39) := Character'Pos ('a');
      Put_U32_LE (H, 40, Data_Size);
      return H;
   end Make_Wav_Header;

   function Compute_Fade_Envelope (Frame : Max_Frames_T; Total : Max_Frames_T) return Bps_Range
   with Global => null
   is
      Fade_Frames : constant I64 := 882;  --  20 ms fade-in / fade-out
      Env_In  : Bps_Range := 10_000;
      Env_Out : Bps_Range := 10_000;
   begin
      if Total = 0 or else Frame >= Total then
         return 0;
      end if;
      if Frame < Fade_Frames then
         Env_In := Clamp_Bps ((Frame * 10_000) / Fade_Frames);
      end if;
      declare
         Rem_End : constant I64 := Total - 1 - Frame;
      begin
         if Rem_End < Fade_Frames then
            Env_Out := Clamp_Bps ((Rem_End * 10_000) / Fade_Frames);
         end if;
      end;
      return (if Env_In < Env_Out then Env_In else Env_Out);
   end Compute_Fade_Envelope;

   function Lerp_Bps
     (V0    : Bps_Range;
      V1    : Bps_Range;
      Step  : Natural;
      Total : Positive) return Bps_Range
   with Global => null,
        Pre    => Step <= Total and then Total <= 64
   is
      Diff : constant I64 := V1 - V0;
   begin
      return Clamp_Bps (V0 + (Diff * I64 (Step)) / I64 (Total));
   end Lerp_Bps;

   function Lerp_Inc
     (I0    : Safe_Inc_U32;
      I1    : Safe_Inc_U32;
      Step  : Natural;
      Total : Positive) return Safe_Inc_U32
   with Global => null,
        Pre    => Step <= Total and then Total <= 64
   is
      V0   : constant I64 := I64 (I0);
      V1   : constant I64 := I64 (I1);
      Res  : constant I64 := V0 + ((V1 - V0) * I64 (Step)) / I64 (Total);
   begin
      if Res <= 0 then
         return 0;
      elsif Res >= 2_147_483_647 then
         return 2_147_483_647;
      else
         return Safe_Inc_U32 (Res);
      end if;
   end Lerp_Inc;

   type Safe_Inc_Arr is array (Voice_Index) of Safe_Inc_U32;

   procedure Render_Wav_Chunk
     (Preset     : Bwg_Preset;
      Plan       : Wav_Render_Plan;
      State      : in out Synth_State;
      Buffer     : out Byte_Array;
      Byte_Count : out Natural)
   is
      Block_Size : constant := 64;

      Rem_Total : constant I64 := Plan.Total_Frames - State.Frame_Pos;
      To_Render : Natural;
      Pos       : Natural := 0;
   begin
      Buffer := [others => 0];
      Byte_Count := 0;

      if Rem_Total <= 0 then
         return;
      end if;

      To_Render :=
        (if Rem_Total >= I64 (Chunk_Max_Frames) then Chunk_Max_Frames
         else Natural (Rem_Total));

      while Pos < To_Render loop
         pragma Loop_Invariant (Pos <= To_Render);
         pragma Loop_Invariant (To_Render <= Chunk_Max_Frames);
         pragma Loop_Invariant (Byte_Count = Pos * 4);
         pragma Loop_Invariant (State.Frame_Pos >= State.Frame_Pos'Loop_Entry);
         pragma Loop_Invariant (State.Frame_Pos <= Plan.Total_Frames);
         pragma Loop_Invariant (State.Cur_Stage <= Plan.Num_Stages);
         pragma Loop_Variant (Increases => Pos);

         if State.Frame_Pos >= Plan.Total_Frames then
            exit;
         end if;

         while State.Cur_Stage < Plan.Num_Stages
           and then State.Frame_Pos >= Plan.Spans (State.Cur_Stage).End_Frame
         loop
            pragma Loop_Invariant (State.Cur_Stage < Plan.Num_Stages);
            pragma Loop_Variant (Increases => State.Cur_Stage);
            State.Cur_Stage := State.Cur_Stage + 1;
         end loop;

         declare
            Cur_S        : constant Stage_Index := State.Cur_Stage;
            Span         : constant Stage_Span := Plan.Spans (Cur_S);
            Sub_Rem      : constant Positive := To_Render - Pos;
            Span_Rem_I64 : constant I64 :=
              (if State.Frame_Pos < Span.End_Frame then
                 Span.End_Frame - State.Frame_Pos
               else I64 (Sub_Rem));
            Span_Cap     : constant Positive :=
              (if Span_Rem_I64 >= I64 (Block_Size) then Block_Size
               elsif Span_Rem_I64 <= 1 then 1
               else Positive (Span_Rem_I64));
            Sub_Frames   : constant Positive :=
              (if Sub_Rem < Span_Cap then Sub_Rem else Span_Cap);
            Local_F      : constant I64 :=
              (if State.Frame_Pos >= Span.Start_Frame then
                 State.Frame_Pos - Span.Start_Frame
               else 0);
            Pass_F       : constant I64 := Local_F mod Span.Single_Pass_Frames;
            End_Pass_F   : constant I64 :=
              (if Pass_F + I64 (Sub_Frames) <= Span.Single_Pass_Frames then
                 Pass_F + I64 (Sub_Frames)
               else Span.Single_Pass_Frames);
            Norm_X0      : constant Curve_X :=
              Curve_X (Clamp_Bps ((Pass_F * 10_000) / Span.Single_Pass_Frames));
            Norm_X1      : constant Curve_X :=
              Curve_X (Clamp_Bps ((End_Pass_F * 10_000) / Span.Single_Pass_Frames));
            Active_V     : constant Voice_Count := Preset.Stages (Cur_S).Num_Voices;
            Inc_L0       : Safe_Inc_Arr  := [others => 0];
            Inc_R0       : Safe_Inc_Arr  := [others => 0];
            Inc_L1       : Safe_Inc_Arr  := [others => 0];
            Inc_R1       : Safe_Inc_Arr  := [others => 0];
            Vol_L0       : Bps_Voice_Arr := [others => 0];
            Vol_R0       : Bps_Voice_Arr := [others => 0];
            Vol_L1       : Bps_Voice_Arr := [others => 0];
            Vol_R1       : Bps_Voice_Arr := [others => 0];
            Am_Depth_L   : Bps_Voice_Arr := [others => 0];
            Am_Depth_R   : Bps_Voice_Arr := [others => 0];
            Am_Inc_L     : Safe_Inc_Arr  := [others => 0];
            Am_Inc_R     : Safe_Inc_Arr  := [others => 0];
            N_Vol_L0     : constant Bps_Range :=
              Clamp_Bps (I64 (Eval_Curve (Preset.Stages (Cur_S).Noise_Vol_Left, Norm_X0)));
            N_Vol_R0     : constant Bps_Range :=
              Clamp_Bps (I64 (Eval_Curve (Preset.Stages (Cur_S).Noise_Vol_Right, Norm_X0)));
            N_Vol_L1     : constant Bps_Range :=
              Clamp_Bps (I64 (Eval_Curve (Preset.Stages (Cur_S).Noise_Vol_Left, Norm_X1)));
            N_Vol_R1     : constant Bps_Range :=
              Clamp_Bps (I64 (Eval_Curve (Preset.Stages (Cur_S).Noise_Vol_Right, Norm_X1)));
            Noise_Active : constant Boolean :=
              N_Vol_L0 > 0 or else N_Vol_R0 > 0 or else N_Vol_L1 > 0 or else N_Vol_R1 > 0;
            N_Smooth_L   : constant Bps_Range :=
              (if Preset.Stages (Cur_S).Noise_Smoothness_Left.Count = 0 then 5_000
               else Clamp_Bps (I64 (Eval_Curve (Preset.Stages (Cur_S).Noise_Smoothness_Left, Norm_X0))));
            N_Smooth_R   : constant Bps_Range :=
              (if Preset.Stages (Cur_S).Noise_Smoothness_Right.Count = 0 then 5_000
               else Clamp_Bps (I64 (Eval_Curve (Preset.Stages (Cur_S).Noise_Smoothness_Right, Norm_X0))));
            N_Depth_L    : constant Bps_Range :=
              Clamp_Bps (I64 (Eval_Curve (Preset.Stages (Cur_S).Noise_Mod_Depth_Left, Norm_X0)));
            N_Depth_R    : constant Bps_Range :=
              Clamp_Bps (I64 (Eval_Curve (Preset.Stages (Cur_S).Noise_Mod_Depth_Right, Norm_X0)));
            N_Am_Inc_L   : constant U32 :=
              (if N_Depth_L > 0 then
                 Period_To_Am_Inc (Eval_Curve (Preset.Stages (Cur_S).Noise_Mod_Period_Left, Norm_X0))
               else 0);
            N_Am_Inc_R   : constant U32 :=
              (if N_Depth_R > 0 then
                 Period_To_Am_Inc (Eval_Curve (Preset.Stages (Cur_S).Noise_Mod_Period_Right, Norm_X0))
               else 0);
            Done_In_Blk  : Natural := 0;
         begin
            if not Noise_Active then
               --  Reset noise filter state during silence to prevent re-entry DC pop.
               State.Pink_L0 := 0;
               State.Pink_L1 := 0;
               State.Pink_L2 := 0;
               State.Pink_R0 := 0;
               State.Pink_R1 := 0;
               State.Pink_R2 := 0;
               State.Brown_L := 0;
               State.Brown_R := 0;
            end if;

            for V in 1 .. Active_V loop
               declare
                  Pitch_L0 : constant I64 :=
                    I64 (Eval_Curve (Preset.Stages (Cur_S).Voices (V).Pitch_Left, Norm_X0)) * 10;
                  Pitch_R0 : constant I64 :=
                    I64 (Eval_Curve (Preset.Stages (Cur_S).Voices (V).Pitch_Right, Norm_X0)) * 10;
                  Beat0    : constant I64 :=
                    I64 (Eval_Curve (Preset.Stages (Cur_S).Voices (V).Beat_Freq, Norm_X0));
                  Pitch_L1 : constant I64 :=
                    I64 (Eval_Curve (Preset.Stages (Cur_S).Voices (V).Pitch_Left, Norm_X1)) * 10;
                  Pitch_R1 : constant I64 :=
                    I64 (Eval_Curve (Preset.Stages (Cur_S).Voices (V).Pitch_Right, Norm_X1)) * 10;
                  Beat1    : constant I64 :=
                    I64 (Eval_Curve (Preset.Stages (Cur_S).Voices (V).Beat_Freq, Norm_X1));
                  FL0, FR0 : Freq_MHz_T;
                  FL1, FR1 : Freq_MHz_T;
               begin
                  if Preset.Stages (Cur_S).Voices (V).Pitch_Left.Split_LR then
                     FL0 := Clamp_Freq (Pitch_L0);
                     FR0 := Clamp_Freq (Pitch_R0);
                     FL1 := Clamp_Freq (Pitch_L1);
                     FR1 := Clamp_Freq (Pitch_R1);
                  else
                     FL0 := Clamp_Freq (Pitch_L0 + Beat0 / 2);
                     FR0 := Clamp_Freq (Pitch_L0 - Beat0 / 2);
                     FL1 := Clamp_Freq (Pitch_L1 + Beat1 / 2);
                     FR1 := Clamp_Freq (Pitch_L1 - Beat1 / 2);
                  end if;
                  Inc_L0 (V) := Freq_To_Inc (FL0);
                  Inc_R0 (V) := Freq_To_Inc (FR0);
                  Inc_L1 (V) := Freq_To_Inc (FL1);
                  Inc_R1 (V) := Freq_To_Inc (FR1);
                  Vol_L0 (V) :=
                    Clamp_Bps (I64 (Eval_Curve (Preset.Stages (Cur_S).Voices (V).Vol_Left, Norm_X0)));
                  Vol_R0 (V) :=
                    Clamp_Bps (I64 (Eval_Curve (Preset.Stages (Cur_S).Voices (V).Vol_Right, Norm_X0)));
                  Vol_L1 (V) :=
                    Clamp_Bps (I64 (Eval_Curve (Preset.Stages (Cur_S).Voices (V).Vol_Left, Norm_X1)));
                  Vol_R1 (V) :=
                    Clamp_Bps (I64 (Eval_Curve (Preset.Stages (Cur_S).Voices (V).Vol_Right, Norm_X1)));
                  Am_Depth_L (V) :=
                    Clamp_Bps (I64 (Eval_Curve (Preset.Stages (Cur_S).Voices (V).Mod_Depth_Left, Norm_X0)));
                  Am_Depth_R (V) :=
                    Clamp_Bps (I64 (Eval_Curve (Preset.Stages (Cur_S).Voices (V).Mod_Depth_Right, Norm_X0)));
                  if Am_Depth_L (V) > 0 then
                     Am_Inc_L (V) :=
                       Period_To_Am_Inc (Eval_Curve (Preset.Stages (Cur_S).Voices (V).Mod_Period_Left, Norm_X0));
                  end if;
                  if Am_Depth_R (V) > 0 then
                     Am_Inc_R (V) :=
                       Period_To_Am_Inc (Eval_Curve (Preset.Stages (Cur_S).Voices (V).Mod_Period_Right, Norm_X0));
                  end if;
               end;
            end loop;

            for F in 0 .. Sub_Frames - 1 loop
               pragma Loop_Invariant (Pos + F < To_Render);
               pragma Loop_Invariant (Done_In_Blk = F);
               pragma Loop_Invariant (Byte_Count = (Pos + F) * 4);
               pragma Loop_Invariant (State.Frame_Pos >= State.Frame_Pos'Loop_Entry);
               pragma Loop_Invariant (State.Frame_Pos <= Plan.Total_Frames);
               exit when State.Frame_Pos >= Plan.Total_Frames;

               declare
                  Acc_L   : I64 := 0;
                  Acc_R   : I64 := 0;
                  Env     : constant Bps_Range :=
                    Compute_Fade_Envelope (State.Frame_Pos, Plan.Total_Frames);
                  Denom   : constant I64 := Plan.Norm_Denom_Bps * 10_000;
                  Out_Idx : constant Natural := (Pos + F) * 4;
                  D_L     : Sine_Val_T;
                  D_R     : Sine_Val_T;
                  S_L     : Sine_Val_T;
                  S_R     : Sine_Val_T;
               begin
                  for V in 1 .. Active_V loop
                     pragma Loop_Invariant (State.Cur_Stage = Cur_S);
                     pragma Loop_Invariant (State.Frame_Pos >= State.Frame_Pos'Loop_Entry);
                     pragma Loop_Invariant (State.Frame_Pos < Plan.Total_Frames);
                     pragma Loop_Invariant
                       (Acc_L in -(I64 (V - 1) * 327_670_000) .. I64 (V - 1) * 327_670_000);
                     pragma Loop_Invariant
                       (Acc_R in -(I64 (V - 1) * 327_670_000) .. I64 (V - 1) * 327_670_000);
                     declare
                        Raw_L : constant Sine_Val_T := Sine_At (State.Tone_Phase_L (V));
                        Raw_R : constant Sine_Val_T := Sine_At (State.Tone_Phase_R (V));
                        Cur_VL : constant Bps_Range :=
                          Lerp_Bps (Vol_L0 (V), Vol_L1 (V), F, Sub_Frames);
                        Cur_VR : constant Bps_Range :=
                          Lerp_Bps (Vol_R0 (V), Vol_R1 (V), F, Sub_Frames);
                        Cur_IL : constant Safe_Inc_U32 :=
                          Lerp_Inc (Inc_L0 (V), Inc_L1 (V), F, Sub_Frames);
                        Cur_IR : constant Safe_Inc_U32 :=
                          Lerp_Inc (Inc_R0 (V), Inc_R1 (V), F, Sub_Frames);
                        Am_L  : Bps_Range := 10_000;
                        Am_R  : Bps_Range := 10_000;
                     begin
                        State.Tone_Phase_L (V) := State.Tone_Phase_L (V) + Cur_IL;
                        State.Tone_Phase_R (V) := State.Tone_Phase_R (V) + Cur_IR;

                        if Am_Depth_L (V) > 0 then
                           Am_L := Compute_Am_Gain (Am_Depth_L (V), Sine_At (State.Tone_Am_L (V)));
                           State.Tone_Am_L (V) := State.Tone_Am_L (V) + Am_Inc_L (V);
                        end if;

                        if Am_Depth_R (V) > 0 then
                           Am_R := Compute_Am_Gain (Am_Depth_R (V), Sine_At (State.Tone_Am_R (V)));
                           State.Tone_Am_R (V) := State.Tone_Am_R (V) + Am_Inc_R (V);
                        end if;

                        declare
                           Eff_L  : constant Bps_Range := Scale_Bps (Cur_VL, Am_L);
                           Eff_R  : constant Bps_Range := Scale_Bps (Cur_VR, Am_R);
                           Term_L : constant Voice_Term_T := I64 (Raw_L) * Eff_L;
                           Term_R : constant Voice_Term_T := I64 (Raw_R) * Eff_R;
                        begin
                           Acc_L := Acc_L + Term_L;
                           Acc_R := Acc_R + Term_R;
                        end;
                     end;
                  end loop;

                  pragma Assert (Acc_L in -3_276_700_000 .. 3_276_700_000);
                  pragma Assert (Acc_R in -3_276_700_000 .. 3_276_700_000);

                  if Noise_Active then
                     declare
                        NL_Sample : Sine_Val_T;
                        NR_Sample : Sine_Val_T;
                        Cur_NVL   : constant Bps_Range :=
                          Lerp_Bps (N_Vol_L0, N_Vol_L1, F, Sub_Frames);
                        Cur_NVR   : constant Bps_Range :=
                          Lerp_Bps (N_Vol_R0, N_Vol_R1, F, Sub_Frames);
                        NAm_L     : Bps_Range := 10_000;
                        NAm_R     : Bps_Range := 10_000;
                     begin
                        Step_Channel_Noise
                          (State.Rng_L, State.Pink_L0, State.Pink_L1, State.Pink_L2,
                           State.Brown_L, N_Smooth_L, NL_Sample);
                        Step_Channel_Noise
                          (State.Rng_R, State.Pink_R0, State.Pink_R1, State.Pink_R2,
                           State.Brown_R, N_Smooth_R, NR_Sample);

                        if N_Depth_L > 0 then
                           NAm_L := Compute_Am_Gain (N_Depth_L, Sine_At (State.Noise_Am_L));
                           State.Noise_Am_L := State.Noise_Am_L + N_Am_Inc_L;
                        end if;

                        if N_Depth_R > 0 then
                           NAm_R := Compute_Am_Gain (N_Depth_R, Sine_At (State.Noise_Am_R));
                           State.Noise_Am_R := State.Noise_Am_R + N_Am_Inc_R;
                        end if;

                        declare
                           NEff_L  : constant Bps_Range := Scale_Bps (Cur_NVL, NAm_L);
                           NEff_R  : constant Bps_Range := Scale_Bps (Cur_NVR, NAm_R);
                           NTerm_L : constant Voice_Term_T := I64 (NL_Sample) * NEff_L;
                           NTerm_R : constant Voice_Term_T := I64 (NR_Sample) * NEff_R;
                        begin
                           Acc_L := Acc_L + NTerm_L;
                           Acc_R := Acc_R + NTerm_R;
                        end;
                     end;
                  end if;

                  declare
                     Clamped_Acc_L : constant Clamped_Acc_T :=
                       (if Acc_L < Clamped_Acc_T'First then Clamped_Acc_T'First
                        elsif Acc_L > Clamped_Acc_T'Last then Clamped_Acc_T'Last
                        else Acc_L);
                     Clamped_Acc_R : constant Clamped_Acc_T :=
                       (if Acc_R < Clamped_Acc_T'First then Clamped_Acc_T'First
                        elsif Acc_R > Clamped_Acc_T'Last then Clamped_Acc_T'Last
                        else Acc_R);
                  begin
                     Step_Hp_Tpdf_Dither (State.Dither_Rng_L, State.Dither_Prev_L, D_L);
                     Step_Hp_Tpdf_Dither (State.Dither_Rng_R, State.Dither_Prev_R, D_R);
                     S_L := Quantize_Dithered_16 (Clamped_Acc_L, Env, Denom, D_L);
                     S_R := Quantize_Dithered_16 (Clamped_Acc_R, Env, Denom, D_R);
                  end;

                  Put_I16_LE (Buffer, Buffer'First + Out_Idx, S_L);
                  Put_I16_LE (Buffer, Buffer'First + Out_Idx + 2, S_R);

                  Byte_Count      := Byte_Count + 4;
                  Done_In_Blk     := Done_In_Blk + 1;
                  State.Frame_Pos := State.Frame_Pos + 1;
               end;
            end loop;

            exit when Done_In_Blk = 0;
            Pos := Pos + Done_In_Blk;
            exit when State.Frame_Pos >= Plan.Total_Frames;
         end;
      end loop;
   end Render_Wav_Chunk;

end Bwg_Wav_Synth;
