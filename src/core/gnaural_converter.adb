pragma SPARK_Mode (On);

with Bwg_Curve_Math; use Bwg_Curve_Math;

package body Gnaural_Converter is

   use type I32;
   use type U32;

   Max_Stage_X_Points : constant := 512;
   subtype Stage_X_Count is Natural range 0 .. Max_Stage_X_Points;
   subtype Stage_X_Index is Positive range 1 .. Max_Stage_X_Points;
   type Stage_X_Array is array (Stage_X_Index) of Curve_X;

   type Voice_Spec_Kind is (Spec_Binaural, Spec_Pink_Noise, Spec_Audio_File);

   type Voice_Spec is record
      Kind      : Voice_Spec_Kind := Spec_Binaural;
      Bwg_Voice : Voice_Index     := 1;
   end record;

   type Voice_Spec_Array is array (Gnaural_Voice_Index) of Voice_Spec;

   procedure Copy_Name_Literal (Src : String; Dst : out Bounded_Name)
   with Global  => null,
        Depends => (Dst => Src),
        Pre     => Src'Length <= Max_Name_Len
   is
   begin
      Dst := (Data => [others => ' '], Len => Src'Length);
      for I in Src'Range loop
         Dst.Data (I - Src'First + 1) := Src (I);
      end loop;
   end Copy_Name_Literal;

   procedure Make_Voice_Label (V_Num : Voice_Index; Dst : out Bounded_Name)
   with Global  => null,
        Depends => (Dst => V_Num)
   is
      Digit1 : constant Character :=
        (if V_Num = 10 then '1' else Character'Val (Character'Pos ('0') + V_Num));
   begin
      if V_Num = 10 then
         Copy_Name_Literal ("BWGen Voice 10", Dst);
      else
         Copy_Name_Literal ("BWGen Voice " & Digit1, Dst);
      end if;
   end Make_Voice_Label;

   function Stage_Duration_Ms (Stage : Bwg_Stage) return Duration_Ms_T is
      --  1 centiminute = 0.01 min = 0.6 s = 600 ms
      Raw : constant U32 := Stage.Duration_Centimin;
      Capped : constant I64 :=
        (if Raw > 100_000_000 then 100_000_000 else I64 (Raw));
   begin
      return Duration_Ms_T (Capped * 600);
   end Stage_Duration_Ms;

   function Preset_Duration_Ms
     (Preset               : Bwg_Preset;
      For_Gnaural_Schedule : Boolean := False) return Duration_Ms_T
   is
      Total   : I64 := 0;
      Rep_Cap : constant U32 :=
        (if For_Gnaural_Schedule and then Preset.Num_Stages > 1 then
           Max_Multi_Stage_Repeats
         else
           Max_Repeat_Count);
   begin
      for S in 1 .. Preset.Num_Stages loop
         pragma Loop_Invariant (Total >= 0 and then Total <= Duration_Ms_T'Last);
         declare
            SD  : constant I64 := I64 (Stage_Duration_Ms (Preset.Stages (S)));
            Rep : constant I64 :=
              (if Preset.Stages (S).Repeat_Count = 0 then 1
               elsif Preset.Stages (S).Repeat_Count > Rep_Cap then I64 (Rep_Cap)
               else I64 (Preset.Stages (S).Repeat_Count));
            Add : constant I64 :=
              (if SD > Duration_Ms_T'Last / Rep then Duration_Ms_T'Last
               else SD * Rep);
         begin
            if Total > Duration_Ms_T'Last - Add then
               Total := Duration_Ms_T'Last;
            else
               Total := Total + Add;
            end if;
         end;
      end loop;
      return Duration_Ms_T (Total);
   end Preset_Duration_Ms;

   procedure Insert_Sorted_Unique
     (Arr       : in out Stage_X_Array;
      Count     : in out Stage_X_Count;
      Val       : Curve_X;
      Truncated : in out Boolean)
   with Global  => null,
        Depends => ((Arr, Count) => (Arr, Count, Val),
                    Truncated    => (Arr, Count, Val, Truncated)),
        Post    => Count >= Count'Old
   is
      Pos : Stage_X_Index := 1;
   begin
      --  Check for duplicate and find insertion index
      for I in 1 .. Count loop
         pragma Loop_Invariant (Pos <= I);
         if Arr (I) = Val then
            return;
         elsif Arr (I) < Val then
            if I < Max_Stage_X_Points then
               Pos := I + 1;
            else
               Truncated := True;
               return;
            end if;
         else
            exit;
         end if;
      end loop;

      if Count = Max_Stage_X_Points then
         Truncated := True;
         return;
      end if;

      --  Shift right from Count down to Pos
      for J in reverse Pos .. Count loop
         pragma Loop_Invariant (J >= Pos and then J <= Count and then Count < Max_Stage_X_Points);
         Arr (J + 1) := Arr (J);
      end loop;

      Arr (Pos) := Val;
      Count     := Count + 1;
   end Insert_Sorted_Unique;

   procedure Collect_Curve_Breakpoints
     (Curve     : Bwg_Curve;
      Arr       : in out Stage_X_Array;
      Count     : in out Stage_X_Count;
      Truncated : in out Boolean)
   with Global  => null,
        Depends => ((Arr, Count) => (Curve, Arr, Count),
                    Truncated    => (Curve, Arr, Count, Truncated)),
        Post    => Count >= Count'Old
   is
      Sub_Divs : constant := 5;
   begin
      for K in 1 .. Curve.Count loop
         pragma Loop_Invariant (Count >= Count'Loop_Entry);
         Insert_Sorted_Unique (Arr, Count, Curve.Points (K).X, Truncated);
      end loop;

      --  Subdivide non-linear segments (Shape /= 10) where value actually changes
      if Curve.Count >= 2 then
         for K in 1 .. Curve.Count - 1 loop
            pragma Loop_Invariant (Count >= Count'Loop_Entry);
            declare
               P0 : constant Bwg_Point := Curve.Points (K);
               P1 : constant Bwg_Point := Curve.Points (K + 1);
            begin
               if P0.Shape /= 10
                 and then P0.Value /= P1.Value
                 and then P1.X > P0.X
                 and then P1.X - P0.X >= 40
               then
                  for Step in 1 .. Sub_Divs - 1 loop
                     declare
                        Span : constant Integer := P1.X - P0.X;
                        Mid  : constant Integer := P0.X + (Span * Step) / Sub_Divs;
                     begin
                        if Mid > P0.X and then Mid < P1.X then
                           Insert_Sorted_Unique (Arr, Count, Curve_X (Mid), Truncated);
                        end if;
                     end;
                  end loop;
               end if;
            end;
         end loop;
      end if;
   end Collect_Curve_Breakpoints;

   procedure Collect_Stage_Breakpoints
     (Stage     : Bwg_Stage;
      Spec      : Voice_Spec;
      Arr       : out Stage_X_Array;
      Count     : out Stage_X_Count;
      Truncated : in out Boolean)
   with Global  => null,
        Depends => ((Arr, Count) => (Stage, Spec),
                    Truncated => (Stage, Spec, Truncated))
   is
   begin
      Arr   := [others => 0];
      Count := 0;
      Insert_Sorted_Unique (Arr, Count, 0, Truncated);
      Insert_Sorted_Unique (Arr, Count, 10_000, Truncated);

      case Spec.Kind is
         when Spec_Binaural =>
            if Spec.Bwg_Voice <= Stage.Num_Voices then
               declare
                  V : Bwg_Voice_Curves renames Stage.Voices (Spec.Bwg_Voice);
               begin
                  Collect_Curve_Breakpoints (V.Beat_Freq, Arr, Count, Truncated);
                  Collect_Curve_Breakpoints (V.Pitch_Left, Arr, Count, Truncated);
                  if V.Pitch_Left.Split_LR then
                     Collect_Curve_Breakpoints (V.Pitch_Right, Arr, Count, Truncated);
                  end if;
                  Collect_Curve_Breakpoints (V.Vol_Left, Arr, Count, Truncated);
                  Collect_Curve_Breakpoints (V.Vol_Right, Arr, Count, Truncated);
               end;
            end if;

         when Spec_Pink_Noise =>
            Collect_Curve_Breakpoints (Stage.Noise_Vol_Left, Arr, Count, Truncated);
            Collect_Curve_Breakpoints (Stage.Noise_Vol_Right, Arr, Count, Truncated);

         when Spec_Audio_File =>
            Collect_Curve_Breakpoints (Stage.Bg_Vol_Left, Arr, Count, Truncated);
            Collect_Curve_Breakpoints (Stage.Bg_Vol_Right, Arr, Count, Truncated);
      end case;
   end Collect_Stage_Breakpoints;

   procedure Sample_Voice_At
     (Stage            : Bwg_Stage;
      Spec             : Voice_Spec;
      X                : Curve_X;
      Vol_Divisor      : Positive;
      Vol_Left         : out Volume_Bps;
      Vol_Right        : out Volume_Bps;
      Beat_MHz         : out Freq_MHz;
      Base_MHz         : out Base_Freq_MHz_T)
   with Global  => null,
        Depends => ((Vol_Left, Vol_Right) => (Stage, Spec, X, Vol_Divisor),
                    (Beat_MHz, Base_MHz)  => (Stage, Spec, X)),
        Pre     => Vol_Divisor <= Max_Gnaural_Voices
   is
      Div : constant I64 := I64 (Vol_Divisor);
   begin
      case Spec.Kind is
         when Spec_Binaural =>
            if Spec.Bwg_Voice <= Stage.Num_Voices then
               declare
                  V  : Bwg_Voice_Curves renames Stage.Voices (Spec.Bwg_Voice);
                  VL : constant I64 := I64 (Eval_Curve (V.Vol_Left, X)) / Div;
                  VR : constant I64 := I64 (Eval_Curve (V.Vol_Right, X)) / Div;
               begin
                  Vol_Left  := Clamp_Volume (VL);
                  Vol_Right := Clamp_Volume (VR);

                  if V.Pitch_Left.Split_LR then
                     declare
                        L_MHz : constant I64 := I64 (Eval_Curve (V.Pitch_Left, X)) * 10;
                        R_MHz : constant I64 := I64 (Eval_Curve (V.Pitch_Right, X)) * 10;
                     begin
                        --  Gnaural BinauralBeat convention:
                        --  Left = Base + Beat/2, Right = Base - Beat/2 => Beat = L - R.
                        Base_MHz := Clamp_Base_Freq ((L_MHz + R_MHz) / 2);
                        Beat_MHz := Clamp_Beat_Freq (L_MHz - R_MHz);
                     end;
                  else
                     declare
                        P_MHz : constant I64 := I64 (Eval_Curve (V.Pitch_Left, X)) * 10;
                        B_MHz : constant I64 := I64 (Eval_Curve (V.Beat_Freq, X));
                     begin
                        Base_MHz := Clamp_Base_Freq (P_MHz);
                        Beat_MHz := Clamp_Beat_Freq (B_MHz);
                     end;
                  end if;
               end;
            else
               --  Inactive voice slot in this stage: silent carrier
               Vol_Left  := 0;
               Vol_Right := 0;
               Base_MHz  := 200_000;
               Beat_MHz  := 0;
            end if;

         when Spec_Pink_Noise =>
            declare
               VL : constant I64 := I64 (Eval_Curve (Stage.Noise_Vol_Left, X)) / Div;
               VR : constant I64 := I64 (Eval_Curve (Stage.Noise_Vol_Right, X)) / Div;
            begin
               Vol_Left  := Clamp_Volume (VL);
               Vol_Right := Clamp_Volume (VR);
               Base_MHz  := 0;
               Beat_MHz  := 0;
            end;

         when Spec_Audio_File =>
            declare
               VL : constant I64 := I64 (Eval_Curve (Stage.Bg_Vol_Left, X)) / Div;
               VR : constant I64 := I64 (Eval_Curve (Stage.Bg_Vol_Right, X)) / Div;
            begin
               Vol_Left  := Clamp_Volume (VL);
               Vol_Right := Clamp_Volume (VR);
               Base_MHz  := 0;
               Beat_MHz  := 0;
            end;
      end case;
   end Sample_Voice_At;

   procedure Reset_Schedule (S : in out Gnaural_Schedule)
   with Global  => null,
        Depends => (S => S),
        Post    => not S.Breakpoints_Truncated
   is
   begin
      S.Title                 := (Data => [others => ' '], Len => 0);
      S.Description           := (Data => [others => ' '], Len => 0);
      S.Total_Time_Ms         := 0;
      S.Loops                 := 1;
      S.Voice_Count           := 0;
      S.Total_Entry_Count     := 0;
      S.Breakpoints_Truncated := False;
      for VI in Gnaural_Voice_Index loop
         S.Voices (VI).Id          := 0;
         S.Voices (VI).Kind        := Voice_Binaural;
         S.Voices (VI).Description := (Data => [others => ' '], Len => 0);
         S.Voices (VI).Entry_Count := 0;
         for EI in Gnaural_Entry_Index loop
            S.Voices (VI).Entries (EI) :=
              (Duration_Ms   => 0,
               Vol_Left_Bps  => 0,
               Vol_Right_Bps => 0,
               Beat_Freq_MHz => 0,
               Base_Freq_MHz => 0);
         end loop;
      end loop;
   end Reset_Schedule;

   procedure Convert_Preset
     (Preset           : Bwg_Preset;
      Normalize_Volume : Boolean;
      Schedule         : in out Gnaural_Schedule;
      Status           : out Convert_Status)
   is
      Specs       : Voice_Spec_Array := [others => (Spec_Binaural, 1)];
      Num_Specs   : Gnaural_Voice_Count := 0;
      Voice_Used  : array (Voice_Index) of Boolean := [others => False];
      Any_Binaural : Boolean := False;
      Has_Noise   : Boolean := False;
      Has_Bg_Wav  : Boolean := False;
      Max_Voices  : Voice_Count := 0;
      Vol_Div     : Positive;
      Single_Stg  : constant Boolean := Preset.Num_Stages = 1;
      Total_Ms    : I64 := 0;
   begin
      Reset_Schedule (Schedule);

      if Preset.Num_Stages = 0 then
         Status := Convert_No_Stages;
         return;
      end if;

      --  Inspect all stages to discover active binaural voices, noise, and audio file
      for S in 1 .. Preset.Num_Stages loop
         pragma Loop_Invariant (S <= Preset.Num_Stages);
         declare
            St : Bwg_Stage renames Preset.Stages (S);
         begin
            if St.Num_Voices > Max_Voices then
               Max_Voices := St.Num_Voices;
            end if;

            for V in 1 .. St.Num_Voices loop
               if Curve_Has_Nonzero (St.Voices (V).Vol_Left)
                 or else Curve_Has_Nonzero (St.Voices (V).Vol_Right)
               then
                  Voice_Used (V) := True;
                  Any_Binaural   := True;
               end if;
            end loop;

            if Curve_Has_Nonzero (St.Noise_Vol_Left)
              or else Curve_Has_Nonzero (St.Noise_Vol_Right)
            then
               Has_Noise := True;
            end if;

            if Preset.Bg_Id = Bg_Id_Wav
              and then Preset.Bg_Name.Len > 0
              and then (Curve_Has_Nonzero (St.Bg_Vol_Left)
                        or else Curve_Has_Nonzero (St.Bg_Vol_Right))
            then
               Has_Bg_Wav := True;
            end if;
         end;
      end loop;

      --  Build Gnaural voice specification list
      for V in 1 .. Max_Voices loop
         pragma Loop_Invariant (Num_Specs < V);
         if Voice_Used (V) then
            Num_Specs := Num_Specs + 1;
            Specs (Num_Specs) := (Kind => Spec_Binaural, Bwg_Voice => V);
         end if;
      end loop;

      --  If no binaural voice had non-zero volume and no noise/bg, keep voice 1
      if not Any_Binaural and then not Has_Noise and then not Has_Bg_Wav and then Max_Voices > 0 then
         Num_Specs := 1;
         Specs (1) := (Kind => Spec_Binaural, Bwg_Voice => 1);
      end if;

      if Has_Noise and then Num_Specs < Max_Gnaural_Voices then
         Num_Specs := Num_Specs + 1;
         Specs (Num_Specs) := (Kind => Spec_Pink_Noise, Bwg_Voice => 1);
      end if;

      if Has_Bg_Wav and then Num_Specs < Max_Gnaural_Voices then
         Num_Specs := Num_Specs + 1;
         Specs (Num_Specs) := (Kind => Spec_Audio_File, Bwg_Voice => 1);
      end if;

      if Num_Specs = 0 then
         Status := Convert_No_Voices;
         return;
      end if;

      if Normalize_Volume then
         Vol_Div := Num_Specs;
      else
         Vol_Div := 1;
      end if;

      --  Compute schedule metadata and total duration
      Schedule.Title       := Preset.Name;
      Schedule.Description := Preset.Description;
      Schedule.Voice_Count := Num_Specs;

      if Single_Stg then
         declare
            Rep : constant U32 := Preset.Stages (1).Repeat_Count;
         begin
            if Rep = 0 then
               Schedule.Loops := 1;
            elsif Rep > Max_Single_Stage_Loops then
               Schedule.Loops := Max_Single_Stage_Loops;
            else
               Schedule.Loops := Positive (Rep);
            end if;
         end;
         Total_Ms := I64 (Stage_Duration_Ms (Preset.Stages (1)));
      else
         Schedule.Loops := 1;
         for S in 1 .. Preset.Num_Stages loop
            pragma Loop_Invariant (Total_Ms >= 0 and then Total_Ms <= Duration_Ms_T'Last);
            declare
               SD  : constant I64 := I64 (Stage_Duration_Ms (Preset.Stages (S)));
               Rep : constant I64 :=
                 (if Preset.Stages (S).Repeat_Count = 0 then 1
                  elsif Preset.Stages (S).Repeat_Count > Max_Multi_Stage_Repeats then
                    I64 (Max_Multi_Stage_Repeats)
                  else I64 (Preset.Stages (S).Repeat_Count));
               Add : constant I64 :=
                 (if SD > Duration_Ms_T'Last / Rep then Duration_Ms_T'Last
                  else SD * Rep);
            begin
               if Total_Ms > Duration_Ms_T'Last - Add then
                  Total_Ms := Duration_Ms_T'Last;
               else
                  Total_Ms := Total_Ms + Add;
               end if;
            end;
         end loop;
      end if;

      if Total_Ms = 0 then
         Status := Convert_Zero_Duration;
         return;
      end if;

      Schedule.Total_Time_Ms     := Duration_Ms_T (Total_Ms);
      Schedule.Total_Entry_Count := 0;

      --  Populate entries for each Gnaural voice
      for VI in 1 .. Num_Specs loop
         pragma Loop_Invariant (VI <= Num_Specs and then Num_Specs <= Max_Gnaural_Voices);
         pragma Loop_Invariant
           (Schedule.Total_Entry_Count <= (VI - 1) * Max_Entries_Per_Voice);
         pragma Loop_Invariant (Schedule.Voice_Count = Num_Specs);
         pragma Loop_Invariant (Schedule.Total_Time_Ms > 0);
         pragma Loop_Invariant
           (for all J in 1 .. VI - 1 =>
              Schedule.Voices (J).Id = J - 1
              and then Schedule.Voices (J).Entry_Count <= Max_Entries_Per_Voice);

         declare
            Spec      : constant Voice_Spec := Specs (VI);
            E_Count   : Gnaural_Entry_Count := 0;
            Last_Stg  : constant Stage_Index := Preset.Num_Stages;
         begin
            Schedule.Voices (VI).Id := VI - 1;
            case Spec.Kind is
               when Spec_Binaural =>
                  Schedule.Voices (VI).Kind := Voice_Binaural;
                  Make_Voice_Label (Spec.Bwg_Voice, Schedule.Voices (VI).Description);
               when Spec_Pink_Noise =>
                  Schedule.Voices (VI).Kind := Voice_Pink_Noise;
                  Copy_Name_Literal ("BWGen Background Noise", Schedule.Voices (VI).Description);
               when Spec_Audio_File =>
                  Schedule.Voices (VI).Kind        := Voice_Audio_File;
                  Schedule.Voices (VI).Description := Preset.Bg_Name;
            end case;

            for S in 1 .. Preset.Num_Stages loop
               pragma Loop_Invariant (S <= Preset.Num_Stages);

               declare
                  St       : Bwg_Stage renames Preset.Stages (S);
                  SD_Ms    : constant Duration_Ms_T := Stage_Duration_Ms (St);
                  Unroll   : constant Positive :=
                    (if Single_Stg or else St.Repeat_Count = 0 then 1
                     elsif St.Repeat_Count > Max_Multi_Stage_Repeats then
                       Max_Multi_Stage_Repeats
                     else Positive (St.Repeat_Count));
                  Xs       : Stage_X_Array;
                  X_Count  : Stage_X_Count;
               begin
                  if SD_Ms > 0 then
                     Collect_Stage_Breakpoints
                       (St, Spec, Xs, X_Count, Schedule.Breakpoints_Truncated);

                     for R in 1 .. Unroll loop
                        declare
                           Cur_T_Ms : I64 := 0;
                        begin
                           if X_Count >= 2 then
                              for K in 1 .. X_Count - 1 loop
                                 pragma Loop_Invariant (Cur_T_Ms >= 0 and then Cur_T_Ms <= I64 (SD_Ms));

                                 declare
                                    X_Start   : constant Curve_X := Xs (K);
                                    X_End     : constant Curve_X := Xs (K + 1);
                                    Next_T_Ms : constant I64 :=
                                      (if K = X_Count - 1 then I64 (SD_Ms)
                                       else (I64 (SD_Ms) * I64 (X_End)) / 10_000);
                                    Seg_Ms    : constant I64 :=
                                      (if Next_T_Ms > Cur_T_Ms then Next_T_Ms - Cur_T_Ms else 0);
                                    VL        : Volume_Bps;
                                    VR        : Volume_Bps;
                                    Beat      : Freq_MHz;
                                    Base      : Base_Freq_MHz_T;
                                 begin
                                    if Seg_Ms > 0 then
                                       if E_Count >= Max_Entries_Per_Voice - 1 then
                                          Status := Convert_Too_Many_Entries;
                                          return;
                                       end if;

                                       Sample_Voice_At
                                         (Stage       => St,
                                          Spec        => Spec,
                                          X           => X_Start,
                                          Vol_Divisor => Vol_Div,
                                          Vol_Left    => VL,
                                          Vol_Right   => VR,
                                          Beat_MHz    => Beat,
                                          Base_MHz    => Base);

                                       E_Count := E_Count + 1;
                                       Schedule.Voices (VI).Entries (E_Count) :=
                                         (Duration_Ms   => Duration_Ms_T (Seg_Ms),
                                          Vol_Left_Bps  => VL,
                                          Vol_Right_Bps => VR,
                                          Beat_Freq_MHz => Beat,
                                          Base_Freq_MHz => Base);
                                       Cur_T_Ms := Next_T_Ms;
                                    end if;
                                 end;
                              end loop;
                           end if;
                        end;
                     end loop;
                  end if;
               end;
            end loop;

            --  Add a terminal endpoint entry if the end state differs from entry 1,
            --  borrowing 10 ms from the final segment so Total_Time_Ms stays exact.
            if E_Count >= 1 and then E_Count < Max_Entries_Per_Voice then
               declare
                  End_VL   : Volume_Bps;
                  End_VR   : Volume_Bps;
                  End_Beat : Freq_MHz;
                  End_Base : Base_Freq_MHz_T;
                  First_E  : constant Gnaural_Entry := Schedule.Voices (VI).Entries (1);
                  Last_E   : constant Gnaural_Entry := Schedule.Voices (VI).Entries (E_Count);
                  Differs  : Boolean;
               begin
                  Sample_Voice_At
                    (Stage       => Preset.Stages (Last_Stg),
                     Spec        => Spec,
                     X           => 10_000,
                     Vol_Divisor => Vol_Div,
                     Vol_Left    => End_VL,
                     Vol_Right   => End_VR,
                     Beat_MHz    => End_Beat,
                     Base_MHz    => End_Base);

                  Differs :=
                    End_VL /= First_E.Vol_Left_Bps
                    or else End_VR /= First_E.Vol_Right_Bps
                    or else End_Beat /= First_E.Beat_Freq_MHz
                    or else End_Base /= First_E.Base_Freq_MHz;

                  if Differs and then Last_E.Duration_Ms > 20 then
                     Schedule.Voices (VI).Entries (E_Count).Duration_Ms :=
                       Last_E.Duration_Ms - 10;
                     E_Count := E_Count + 1;
                     Schedule.Voices (VI).Entries (E_Count) :=
                       (Duration_Ms   => 10,
                        Vol_Left_Bps  => End_VL,
                        Vol_Right_Bps => End_VR,
                        Beat_Freq_MHz => End_Beat,
                        Base_Freq_MHz => End_Base);
                  end if;
               end;
            end if;

            Schedule.Voices (VI).Entry_Count := E_Count;
            Schedule.Total_Entry_Count       := Schedule.Total_Entry_Count + E_Count;
         end;
      end loop;

      Status := Convert_Ok;
   end Convert_Preset;

end Gnaural_Converter;
