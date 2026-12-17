pragma SPARK_Mode (On);

with Interfaces; use Interfaces;

package body Bwg_Parser is

   function Read_U16_LE (Data : Byte_Array; Pos : Natural) return Unsigned_16
   with Pre => Data'First = 0
               and then Data'Length >= 2
               and then Pos <= Data'Last - 1
   is
      B0 : constant Unsigned_16 := Unsigned_16 (Data (Pos));
      B1 : constant Unsigned_16 := Unsigned_16 (Data (Pos + 1));
   begin
      return B0 or Shift_Left (B1, 8);
   end Read_U16_LE;

   function Read_I16_LE (Data : Byte_Array; Pos : Natural) return Integer
   with Pre => Data'First = 0
               and then Data'Length >= 2
               and then Pos <= Data'Last - 1
   is
      U : constant Unsigned_16 := Read_U16_LE (Data, Pos);
   begin
      if U >= 32_768 then
         return Integer (U) - 65_536;
      else
         return Integer (U);
      end if;
   end Read_I16_LE;

   function Read_U32_LE (Data : Byte_Array; Pos : Natural) return U32
   with Pre => Data'First = 0
               and then Data'Length >= 4
               and then Pos <= Data'Last - 3
   is
      B0 : constant U32 := U32 (Data (Pos));
      B1 : constant U32 := U32 (Data (Pos + 1));
      B2 : constant U32 := U32 (Data (Pos + 2));
      B3 : constant U32 := U32 (Data (Pos + 3));
   begin
      return B0
             or Shift_Left (B1, 8)
             or Shift_Left (B2, 16)
             or Shift_Left (B3, 24);
   end Read_U32_LE;

   function U32_To_I32 (U : U32) return I32 is
   begin
      if U <= U32 (I32'Last) then
         return I32 (U);
      else
         --  Two's complement conversion without overflow
         return -I32 (not U) - 1;
      end if;
   end U32_To_I32;

   function Read_I32_LE (Data : Byte_Array; Pos : Natural) return I32
   with Pre => Data'First = 0
               and then Data'Length >= 4
               and then Pos <= Data'Last - 3
   is
   begin
      return U32_To_I32 (Read_U32_LE (Data, Pos));
   end Read_I32_LE;

   procedure Read_CString_Name
     (Data    : Byte_Array;
      Pos     : Natural;
      Max_Raw : Name_Length;
      Result  : out Bounded_Name)
   with Global  => null,
        Depends => (Result => (Data, Pos, Max_Raw)),
        Pre     => Data'First = 0 and then Data'Length <= Max_Bwg_File_Size
   is
      Idx   : Natural := 0;
      Limit : Natural;
   begin
      Result := (Data => [others => ' '], Len => 0);

      if Data'Length = 0 or else Pos > Data'Last then
         return;
      end if;

      Limit := Max_Raw;
      if Data'Last - Pos + 1 < Limit then
         Limit := Data'Last - Pos + 1;
      end if;

      while Idx < Limit loop
         pragma Loop_Invariant (Idx <= Limit);
         pragma Loop_Invariant (Limit <= Max_Name_Len);
         pragma Loop_Invariant (Pos + Idx <= Data'Last);
         pragma Loop_Invariant (Result.Len = Idx);

         declare
            B : constant Byte := Data (Pos + Idx);
         begin
            exit when B = 0;
            Result.Len := Result.Len + 1;
            Result.Data (Result.Len) := Character'Val (B);
            Idx := Idx + 1;
         end;
      end loop;
   end Read_CString_Name;

   procedure Read_CString_Desc
     (Data      : Byte_Array;
      Pos       : Natural;
      End_Pos   : out Natural;
      Result    : out Bounded_Desc;
      Found_Nul : out Boolean)
   with Global  => null,
        Depends => ((End_Pos, Result, Found_Nul) => (Data, Pos)),
        Pre     => Data'First = 0 and then Data'Length <= Max_Bwg_File_Size,
        Post    => (if Found_Nul then End_Pos > Pos and then End_Pos <= Data'Length)
   is
      Cur : Natural := Pos;
   begin
      Result    := (Data => [others => ' '], Len => 0);
      End_Pos   := Pos;
      Found_Nul := False;

      if Data'Length = 0 or else Pos > Data'Last then
         return;
      end if;

      while Cur <= Data'Last loop
         pragma Loop_Invariant (Cur >= Pos);
         pragma Loop_Invariant (Cur <= Data'Last);
         pragma Loop_Variant (Increases => Cur);

         declare
            B : constant Byte := Data (Cur);
         begin
            if B = 0 then
               Found_Nul := True;
               End_Pos   := Cur + 1;
               return;
            end if;

            if Result.Len < Max_Desc_Len then
               Result.Len := Result.Len + 1;
               Result.Data (Result.Len) := Character'Val (B);
            end if;

            exit when Cur = Data'Last;
            Cur := Cur + 1;
         end;
      end loop;
   end Read_CString_Desc;

   procedure Skip_CString_Desc
     (Data      : Byte_Array;
      Pos       : Natural;
      End_Pos   : out Natural;
      Found_Nul : out Boolean)
   with Global  => null,
        Depends => ((End_Pos, Found_Nul) => (Data, Pos)),
        Pre     => Data'First = 0 and then Data'Length <= Max_Bwg_File_Size,
        Post    => (if Found_Nul then End_Pos > Pos and then End_Pos <= Data'Length)
   is
      Cur : Natural := Pos;
   begin
      End_Pos   := Pos;
      Found_Nul := False;

      if Data'Length = 0 or else Pos > Data'Last then
         return;
      end if;

      while Cur <= Data'Last loop
         pragma Loop_Invariant (Cur >= Pos);
         pragma Loop_Invariant (Cur <= Data'Last);
         pragma Loop_Variant (Increases => Cur);

         if Data (Cur) = 0 then
            Found_Nul := True;
            End_Pos   := Cur + 1;
            return;
         end if;

         exit when Cur = Data'Last;
         Cur := Cur + 1;
      end loop;
   end Skip_CString_Desc;

   function Clamp_Curve_X (V : Integer) return Curve_X is
   begin
      if V < 0 then
         return 0;
      elsif V > 10_000 then
         return 10_000;
      else
         return Curve_X (V);
      end if;
   end Clamp_Curve_X;

   procedure Parse_Header
     (Data   : Byte_Array;
      Header : out Bwg_Header;
      Status : out Parse_Status)
   is
      Magic_Prefix : constant String := "BrainWave Generator File";
      Ver_Std      : U32;
      Ver_Alt      : U32;
   begin
      Header := (Version       => Version_3,
                 App_Version   => 0,
                 Header_Size   => 136,
                 Crlf_Stripped => False);

      if Data'Length < 135 then
         Status := Status_Too_Short;
         return;
      end if;

      --  Check ASCII magic prefix
      for I in Magic_Prefix'Range loop
         declare
            Idx : constant Natural := I - Magic_Prefix'First;
         begin
            if Data (Idx) /= Character'Pos (Magic_Prefix (I)) then
               Status := Status_Invalid_Header;
               return;
            end if;
         end;
      end loop;

      --  Check standard 0x88-byte header first (version at offset 0x80)
      if Data'Length >= 136 then
         Ver_Std := Read_U32_LE (Data, 16#80#);
         if Ver_Std = 3 then
            Header := (Version       => Version_3,
                       App_Version   => Read_U32_LE (Data, 16#84#),
                       Header_Size   => 136,
                       Crlf_Stripped => False);
            Status := Status_Ok;
            return;
         elsif Ver_Std = 2 then
            Header := (Version       => Version_2,
                       App_Version   => Read_U32_LE (Data, 16#84#),
                       Header_Size   => 136,
                       Crlf_Stripped => False);
            Status := Status_Ok;
            return;
         end if;
      end if;

      --  Check CRLF-stripped 0x87-byte header (version at offset 0x7F)
      Ver_Alt := Read_U32_LE (Data, 16#7F#);
      if Ver_Alt = 3 then
         Header := (Version       => Version_3,
                    App_Version   => Read_U32_LE (Data, 16#83#),
                    Header_Size   => 135,
                    Crlf_Stripped => True);
         Status := Status_Ok;
         return;
      elsif Ver_Alt = 2 then
         Header := (Version       => Version_2,
                    App_Version   => Read_U32_LE (Data, 16#83#),
                    Header_Size   => 135,
                    Crlf_Stripped => True);
         Status := Status_Ok;
         return;
      end if;

      Status := Status_Unsupported_Version;
   end Parse_Header;

   procedure Read_V3_Curve
     (Data       : Byte_Array;
      Pos        : Natural;
      Store      : Boolean;
      Curve      : out Bwg_Curve;
      Next_Pos   : out Natural;
      Status     : out Parse_Status)
   with Global  => null,
        Depends => (Curve              => (Data, Pos, Store),
                    (Next_Pos, Status) => (Data, Pos)),
        Pre     => Data'First = 0 and then Data'Length <= Max_Bwg_File_Size,
        Post    => (if Status = Status_Ok then Next_Pos > Pos and then Next_Pos <= Data'Length)
   is
      N_Pts     : Natural;
      Split_Val : Byte;
      Cur       : Natural;
      Pts_Bytes : Natural;
      Prev_X    : Curve_X := 0;
   begin
      Curve    := (Count    => 0,
                   Split_LR => False,
                   Points   => [others => (0, 0, 10)]);
      Next_Pos := Pos;

      --  Curve header is 0x18 (24) bytes
      if Data'Length < 24 or else Pos > Data'Last - 23 then
         Status := Status_Corrupt_Curve;
         return;
      end if;

      N_Pts := Natural (Data (Pos));
      if N_Pts < 2 or else N_Pts > Max_Curve_Points then
         Status := Status_Corrupt_Curve;
         return;
      end if;

      Split_Val := Data (Pos + 16#15#);
      Pts_Bytes := N_Pts * 8;
      Cur       := Pos + 24;

      if Cur > Data'Last or else Data'Last - Cur + 1 < Pts_Bytes then
         Status := Status_Corrupt_Curve;
         return;
      end if;

      if Store then
         Curve.Count    := N_Pts;
         Curve.Split_LR := Split_Val /= 0;
      end if;

      for K in 1 .. N_Pts loop
         pragma Loop_Invariant (Cur = Pos + 24 + (K - 1) * 8);
         pragma Loop_Invariant (Cur <= Data'Last - 7);

         declare
            Raw_Shape : constant Natural := Natural (Data (Cur + 6));
            Clamped_X : Curve_X;
         begin
            if Raw_Shape > 20 then
               Status := Status_Corrupt_Curve;
               return;
            end if;

            if Store then
               Clamped_X := Clamp_Curve_X (Read_I16_LE (Data, Cur + 4));
               if K > 1 and then Clamped_X < Prev_X then
                  Clamped_X := Prev_X;
               end if;
               Prev_X := Clamped_X;

               Curve.Points (K) :=
                 (Value => Read_I32_LE (Data, Cur),
                  X     => Clamped_X,
                  Shape => Curve_Shape (Raw_Shape));
            end if;
         end;

         Cur := Cur + 8;
      end loop;

      Next_Pos := Cur;
      Status   := Status_Ok;
   end Read_V3_Curve;

   procedure Read_V2_Curve
     (Data       : Byte_Array;
      Pos        : Natural;
      Scale_Mult : I32;
      Store      : Boolean;
      Curve      : out Bwg_Curve;
      Next_Pos   : out Natural;
      Status     : out Parse_Status)
   with Global  => null,
        Depends => (Curve              => (Data, Pos, Scale_Mult, Store),
                    (Next_Pos, Status) => (Data, Pos)),
        Pre     => Data'First = 0
                   and then Data'Length <= Max_Bwg_File_Size
                   and then Scale_Mult in 1 .. 1_000,
        Post    => (if Status = Status_Ok then Next_Pos > Pos and then Next_Pos <= Data'Length)
   is
      N_Pts     : Natural;
      Cur       : Natural;
      Pts_Bytes : Natural;
      Prev_X    : Curve_X := 0;
   begin
      Curve    := (Count    => 0,
                   Split_LR => False,
                   Points   => [others => (0, 0, 10)]);
      Next_Pos := Pos;

      --  V2 curve header is 0xB8 (184) bytes
      if Data'Length < 184 or else Pos > Data'Last - 183 then
         Status := Status_Corrupt_Curve;
         return;
      end if;

      N_Pts := Natural (Data (Pos));
      if N_Pts < 2 or else N_Pts > 32 then
         Status := Status_Corrupt_Curve;
         return;
      end if;

      Pts_Bytes := N_Pts * 12;
      Cur       := Pos + 184;

      if Cur > Data'Last or else Data'Last - Cur + 1 < Pts_Bytes then
         Status := Status_Corrupt_Curve;
         return;
      end if;

      if Store then
         Curve.Count    := N_Pts;
         Curve.Split_LR := False;
      end if;

      for K in 1 .. N_Pts loop
         pragma Loop_Invariant (Cur = Pos + 184 + (K - 1) * 12);
         pragma Loop_Invariant (Cur <= Data'Last - 11);

         declare
            Raw_Val   : constant I64     := I64 (Read_I32_LE (Data, Cur));
            Raw_X     : constant I32     := Read_I32_LE (Data, Cur + 4);
            Raw_Shape : constant Natural := Natural (Data (Cur + 8));
            Scaled    : I64;
            Clamped_V : I32;
            X_Int     : Integer;
            Clamped_X : Curve_X;
         begin
            if Raw_Shape > 20 then
               Status := Status_Corrupt_Curve;
               return;
            end if;

            if Store then
               Scaled := Raw_Val * I64 (Scale_Mult);
               if Scaled < I64 (I32'First) then
                  Clamped_V := I32'First;
               elsif Scaled > I64 (I32'Last) then
                  Clamped_V := I32'Last;
               else
                  Clamped_V := I32 (Scaled);
               end if;

               if Raw_X < 0 then
                  X_Int := 0;
               elsif Raw_X > 10_000 then
                  X_Int := 10_000;
               else
                  X_Int := Integer (Raw_X);
               end if;

               Clamped_X := Curve_X (X_Int);
               if K > 1 and then Clamped_X < Prev_X then
                  Clamped_X := Prev_X;
               end if;
               Prev_X := Clamped_X;

               Curve.Points (K) :=
                 (Value => Clamped_V,
                  X     => Clamped_X,
                  Shape => Curve_Shape (Raw_Shape));
            end if;
         end;

         Cur := Cur + 12;
      end loop;

      Next_Pos := Cur;
      Status   := Status_Ok;
   end Read_V2_Curve;

   procedure Reset_Curve (C : out Bwg_Curve)
   with Global  => null,
        Depends => (C => null)
   is
   begin
      C := (Count    => 0,
            Split_LR => False,
            Points   => [others => (Value => 0, X => 0, Shape => 10)]);
   end Reset_Curve;

   procedure Reset_Preset (P : in out Bwg_Preset)
   with Global  => null,
        Depends => (P => P),
        Post    => P.Num_Stages = 0
   is
   begin
      P.Name               := (Data => [others => ' '], Len => 0);
      P.Description        := (Data => [others => ' '], Len => 0);
      P.Num_Stages         := 0;
      P.Continue_After_End := False;
      P.Bg_Id              := Bg_Id_None;
      P.Bg_Name            := (Data => [others => ' '], Len => 0);
      for S in Stage_Index loop
         P.Stages (S).Num_Voices        := 0;
         P.Stages (S).Duration_Centimin := 0;
         P.Stages (S).Repeat_Count      := 1;
         Reset_Curve (P.Stages (S).Bg_Vol_Left);
         Reset_Curve (P.Stages (S).Bg_Vol_Right);
         Reset_Curve (P.Stages (S).Noise_Vol_Left);
         Reset_Curve (P.Stages (S).Noise_Vol_Right);
         Reset_Curve (P.Stages (S).Noise_Smoothness_Left);
         Reset_Curve (P.Stages (S).Noise_Smoothness_Right);
         Reset_Curve (P.Stages (S).Noise_Mod_Depth_Left);
         Reset_Curve (P.Stages (S).Noise_Mod_Depth_Right);
         Reset_Curve (P.Stages (S).Noise_Mod_Period_Left);
         Reset_Curve (P.Stages (S).Noise_Mod_Period_Right);
         for V in Voice_Index loop
            Reset_Curve (P.Stages (S).Voices (V).Beat_Freq);
            Reset_Curve (P.Stages (S).Voices (V).Pitch_Left);
            Reset_Curve (P.Stages (S).Voices (V).Pitch_Right);
            Reset_Curve (P.Stages (S).Voices (V).Vol_Left);
            Reset_Curve (P.Stages (S).Voices (V).Vol_Right);
            Reset_Curve (P.Stages (S).Voices (V).Mod_Depth_Left);
            Reset_Curve (P.Stages (S).Voices (V).Mod_Depth_Right);
            Reset_Curve (P.Stages (S).Voices (V).Mod_Period_Left);
            Reset_Curve (P.Stages (S).Voices (V).Mod_Period_Right);
         end loop;
      end loop;
   end Reset_Preset;

   procedure Parse_V3_Preset
     (Data        : Byte_Array;
      Header      : Bwg_Header;
      Offset      : Natural;
      Preset      : in out Bwg_Preset;
      Next_Offset : out Natural;
      Status      : out Parse_Status)
   with Global  => null,
        Depends => ((Preset, Status) => (Data, Offset, Preset),
                    Next_Offset      => (Data, Header, Offset, Preset)),
        Pre     => Data'First = 0 and then Data'Length <= Max_Bwg_File_Size,
        Post    => (if Status = Status_Ok then
                      Next_Offset > Offset
                      and then Next_Offset <= Data'Length
                      and then Preset.Num_Stages >= 1)
   is
      Struct_Size : constant Natural := 16#66C#;
      Rec_Len     : U32;
      Flag        : Byte;
      Num_Stg     : Natural;
      Cur         : Natural;
      Found_Nul   : Boolean;
      Dummy_Curve : Bwg_Curve;
      Tmp_Curve   : Bwg_Curve;
   begin
      Reset_Preset (Preset);
      Next_Offset := Offset;

      if Data'Length < Struct_Size or else Offset > Data'Last - (Struct_Size - 1) then
         Status := Status_Corrupt_Record;
         return;
      end if;

      Rec_Len := Read_U32_LE (Data, Offset);
      Flag    := Data (Offset + 4);

      if Flag /= 0 or else Rec_Len < U32 (Struct_Size) or else Rec_Len > 16#3768EB# then
         Status := Status_Corrupt_Record;
         return;
      end if;

      Read_CString_Name (Data, Offset + 5, 255, Preset.Name);

      Num_Stg := Natural (Data (Offset + 16#498#));
      if Num_Stg = 0 or else Num_Stg > Max_Stages then
         Status := Status_Corrupt_Record;
         return;
      end if;
      Preset.Num_Stages := Num_Stg;

      Preset.Bg_Id := Read_U32_LE (Data, Offset + 16#49C#);
      Read_CString_Name (Data, Offset + 16#4A0#, 255, Preset.Bg_Name);
      Preset.Continue_After_End := Data (Offset + 16#658#) /= 0;

      --  Read per-stage metadata headers (0x114 + s * 0x24)
      for S in 1 .. Num_Stg loop
         pragma Loop_Invariant (S <= Num_Stg and then Num_Stg <= Max_Stages);
         declare
            SO : constant Natural := Offset + 16#114# + (S - 1) * 16#24#;
            NV : constant Natural := Natural (Data (SO + 4));
         begin
            if NV > Max_Voices_Per_Stage then
               Status := Status_Corrupt_Record;
               return;
            end if;
            Preset.Stages (S).Num_Voices        := NV;
            Preset.Stages (S).Duration_Centimin := Read_U32_LE (Data, SO + 8);
            Preset.Stages (S).Repeat_Count      := Read_U32_LE (Data, SO + 12);
            if Preset.Stages (S).Repeat_Count = 0 then
               Preset.Stages (S).Repeat_Count := 1;
            end if;
         end;
      end loop;

      --  Null-terminated description immediately follows the 0x66C struct
      Read_CString_Desc
        (Data      => Data,
         Pos       => Offset + Struct_Size,
         End_Pos   => Cur,
         Result    => Preset.Description,
         Found_Nul => Found_Nul);

      if not Found_Nul then
         Status := Status_Corrupt_Record;
         return;
      end if;

      --  Read curves for every stage: 36 global + Num_Voices * 14 voice curves
      for S in 1 .. Num_Stg loop
         pragma Loop_Invariant (S <= Num_Stg and then Num_Stg <= Max_Stages);
         pragma Loop_Invariant (Cur > Offset and then Cur <= Data'Length);
         pragma Loop_Invariant (Preset.Num_Stages = Num_Stg);
         declare
            NV        : constant Voice_Count := Preset.Stages (S).Num_Voices;
            N_Curves  : constant Natural     := 36 + NV * 14;
            Curve_St  : Parse_Status;
            Next_Cur  : Natural;
         begin
            for C in 0 .. N_Curves - 1 loop
               pragma Loop_Invariant (N_Curves = 36 + NV * 14);
               pragma Loop_Invariant (Cur > Offset and then Cur <= Data'Length);
               pragma Loop_Invariant (Preset.Num_Stages = Num_Stg);
               declare
                  Keep : Boolean := False;
               begin
                  if C = 0 or else C = 1 or else C = 5 or else C = 6
                    or else C = 7 or else C = 8
                    or else C = 30 or else C = 31
                    or else C = 32 or else C = 33
                  then
                     Keep := True;
                  elsif C >= 36 then
                     declare
                        Rel : constant Natural := (C - 36) mod 14;
                     begin
                        if Rel <= 4 or else (Rel >= 9 and then Rel <= 12) then
                           Keep := True;
                        end if;
                     end;
                  end if;

                  if Keep then
                     Read_V3_Curve (Data, Cur, True, Tmp_Curve, Next_Cur, Curve_St);
                  else
                     Read_V3_Curve (Data, Cur, False, Dummy_Curve, Next_Cur, Curve_St);
                  end if;

                  if Curve_St /= Status_Ok then
                     Status := Curve_St;
                     return;
                  end if;

                  Cur := Next_Cur;

                  if Keep then
                     if C = 0 then
                        Preset.Stages (S).Bg_Vol_Left := Tmp_Curve;
                     elsif C = 1 then
                        Preset.Stages (S).Bg_Vol_Right := Tmp_Curve;
                     elsif C = 5 then
                        Preset.Stages (S).Noise_Vol_Left := Tmp_Curve;
                     elsif C = 6 then
                        Preset.Stages (S).Noise_Vol_Right := Tmp_Curve;
                     elsif C = 7 then
                        Preset.Stages (S).Noise_Smoothness_Left := Tmp_Curve;
                     elsif C = 8 then
                        Preset.Stages (S).Noise_Smoothness_Right := Tmp_Curve;
                     elsif C = 30 then
                        Preset.Stages (S).Noise_Mod_Depth_Left := Tmp_Curve;
                     elsif C = 31 then
                        Preset.Stages (S).Noise_Mod_Depth_Right := Tmp_Curve;
                     elsif C = 32 then
                        Preset.Stages (S).Noise_Mod_Period_Left := Tmp_Curve;
                     elsif C = 33 then
                        Preset.Stages (S).Noise_Mod_Period_Right := Tmp_Curve;
                     elsif C >= 36 then
                        declare
                           V_Idx : constant Voice_Index := ((C - 36) / 14) + 1;
                           Rel   : constant Natural     := (C - 36) mod 14;
                        begin
                           case Rel is
                              when 0 =>
                                 Preset.Stages (S).Voices (V_Idx).Beat_Freq := Tmp_Curve;
                              when 1 =>
                                 Preset.Stages (S).Voices (V_Idx).Pitch_Left := Tmp_Curve;
                              when 2 =>
                                 Preset.Stages (S).Voices (V_Idx).Pitch_Right := Tmp_Curve;
                              when 3 =>
                                 Preset.Stages (S).Voices (V_Idx).Vol_Left := Tmp_Curve;
                              when 4 =>
                                 Preset.Stages (S).Voices (V_Idx).Vol_Right := Tmp_Curve;
                              when 9 =>
                                 Preset.Stages (S).Voices (V_Idx).Mod_Depth_Left := Tmp_Curve;
                              when 10 =>
                                 Preset.Stages (S).Voices (V_Idx).Mod_Depth_Right := Tmp_Curve;
                              when 11 =>
                                 Preset.Stages (S).Voices (V_Idx).Mod_Period_Left := Tmp_Curve;
                              when 12 =>
                                 Preset.Stages (S).Voices (V_Idx).Mod_Period_Right := Tmp_Curve;
                              when others =>
                                 null;
                           end case;
                        end;
                     end if;
                  end if;
               end;
            end loop;
         end;
      end loop;

      --  Advance Next_Offset: use recorded Rec_Len for intact files,
      --  or parsed Cur for CRLF-stripped files where description lost \r bytes.
      if not Header.Crlf_Stripped
        and then Offset <= Data'Length
        and then Natural (Rec_Len) <= Data'Length - Offset
      then
         Next_Offset := Offset + Natural (Rec_Len);
      else
         Next_Offset := Cur;
      end if;

      Status := Status_Ok;
   end Parse_V3_Preset;

   procedure Parse_V2_Preset
     (Data        : Byte_Array;
      Header      : Bwg_Header;
      Offset      : Natural;
      Preset      : in out Bwg_Preset;
      Next_Offset : out Natural;
      Status      : out Parse_Status)
   with Global  => null,
        Depends => ((Preset, Status) => (Data, Offset, Preset),
                    Next_Offset      => (Data, Header, Offset, Preset)),
        Pre     => Data'First = 0 and then Data'Length <= Max_Bwg_File_Size,
        Post    => (if Status = Status_Ok then
                      Next_Offset > Offset
                      and then Next_Offset <= Data'Length
                      and then Preset.Num_Stages >= 1)
   is
      Struct_Size : constant Natural := 16#514#;
      Rec_Len     : U32;
      Flag        : Byte;
      Num_Stg     : Natural;
      Cur         : Natural;
      Found_Nul   : Boolean;
      Bg_Byte     : Byte;
      Is_Noise_Bg : Boolean;
      Dummy_Curve : Bwg_Curve;
      Tmp_Curve   : Bwg_Curve;
   begin
      Reset_Preset (Preset);
      Next_Offset := Offset;

      if Data'Length < Struct_Size or else Offset > Data'Last - (Struct_Size - 1) then
         Status := Status_Corrupt_Record;
         return;
      end if;

      Rec_Len := Read_U32_LE (Data, Offset);
      Flag    := Data (Offset + 4);

      if Flag /= 0 or else Rec_Len < U32 (Struct_Size) or else Rec_Len > 16#3768EB# then
         Status := Status_Corrupt_Record;
         return;
      end if;

      Read_CString_Name (Data, Offset + 5, 255, Preset.Name);

      Num_Stg := Natural (Data (Offset + 16#354#));
      if Num_Stg = 0 or else Num_Stg > Max_V2_Stages then
         Status := Status_Corrupt_Record;
         return;
      end if;
      Preset.Num_Stages := Num_Stg;

      Bg_Byte     := Data (Offset + 16#355#);
      Is_Noise_Bg := Bg_Byte = 16#FD# or else Bg_Byte = 16#FE#;
      if Bg_Byte = 16#FF# then
         Preset.Bg_Id := Bg_Id_Wav;
         Read_CString_Name (Data, Offset + 16#356#, 255, Preset.Bg_Name);
      else
         Preset.Bg_Id := Bg_Id_None;
      end if;

      --  V2 per-stage headers (0x114 + s * 0x24):
      --    +0x04: num voices, +0x14 (0x128 - 0x114): minutes, +0x18 (0x12C - 0x114): repeat
      for S in 1 .. Num_Stg loop
         pragma Loop_Invariant (S <= Num_Stg and then Num_Stg <= 16);
         declare
            SO      : constant Natural := Offset + 16#114# + (S - 1) * 16#24#;
            NV      : constant Natural := Natural (Data (SO + 4));
            Raw_Min : constant U32     := Read_U32_LE (Data, SO + 16#14#);
         begin
            if NV > Max_Voices_Per_Stage then
               Status := Status_Corrupt_Record;
               return;
            end if;
            Preset.Stages (S).Num_Voices := NV;
            if Raw_Min <= U32'Last / 100 then
               Preset.Stages (S).Duration_Centimin := Raw_Min * 100;
            else
               Preset.Stages (S).Duration_Centimin := 600_000;
            end if;
            Preset.Stages (S).Repeat_Count := Read_U32_LE (Data, SO + 16#18#);
            if Preset.Stages (S).Repeat_Count = 0 then
               Preset.Stages (S).Repeat_Count := 1;
            end if;
         end;
      end loop;

      Read_CString_Desc
        (Data      => Data,
         Pos       => Offset + Struct_Size,
         End_Pos   => Cur,
         Result    => Preset.Description,
         Found_Nul => Found_Nul);

      if not Found_Nul then
         Status := Status_Corrupt_Record;
         return;
      end if;

      --  V2 curves per stage: 6 global + Num_Voices * 5
      --  Global 0: Noise vol (if Is_Noise_Bg) else Bg vol (scale *100)
      --  Voice v (6 + v*5): +0 Beat (*1000), +1 Vol (*100), +2 Pitch (*100)
      for S in 1 .. Num_Stg loop
         pragma Loop_Invariant (S <= Num_Stg and then Num_Stg <= Max_V2_Stages);
         pragma Loop_Invariant (Cur > Offset and then Cur <= Data'Length);
         pragma Loop_Invariant (Preset.Num_Stages = Num_Stg);
         declare
            NV       : constant Voice_Count := Preset.Stages (S).Num_Voices;
            N_Curves : constant Natural     := 6 + NV * 5;
            Curve_St : Parse_Status;
            Next_Cur : Natural;
         begin
            for C in 0 .. N_Curves - 1 loop
               pragma Loop_Invariant (N_Curves = 6 + NV * 5);
               pragma Loop_Invariant (Cur > Offset and then Cur <= Data'Length);
               pragma Loop_Invariant (Preset.Num_Stages = Num_Stg);
               declare
                  Keep  : Boolean := False;
                  Scale : I32     := 1;
               begin
                  if C = 0 then
                     Keep  := True;
                     Scale := 100;
                  elsif C >= 6 then
                     declare
                        Rel : constant Natural := (C - 6) mod 5;
                     begin
                        if Rel = 0 then
                           Keep  := True;
                           Scale := 1_000;
                        elsif Rel = 1 or else Rel = 2 then
                           Keep  := True;
                           Scale := 100;
                        end if;
                     end;
                  end if;

                  if Keep then
                     Read_V2_Curve (Data, Cur, Scale, True, Tmp_Curve, Next_Cur, Curve_St);
                  else
                     Read_V2_Curve (Data, Cur, 1, False, Dummy_Curve, Next_Cur, Curve_St);
                  end if;

                  if Curve_St /= Status_Ok then
                     Status := Curve_St;
                     return;
                  end if;

                  Cur := Next_Cur;

                  if Keep then
                     if C = 0 then
                        if Is_Noise_Bg then
                           Preset.Stages (S).Noise_Vol_Left  := Tmp_Curve;
                           Preset.Stages (S).Noise_Vol_Right := Tmp_Curve;
                        else
                           Preset.Stages (S).Bg_Vol_Left  := Tmp_Curve;
                           Preset.Stages (S).Bg_Vol_Right := Tmp_Curve;
                        end if;
                     elsif C >= 6 then
                        declare
                           V_Idx : constant Voice_Index := ((C - 6) / 5) + 1;
                           Rel   : constant Natural     := (C - 6) mod 5;
                        begin
                           if Rel = 0 then
                              Preset.Stages (S).Voices (V_Idx).Beat_Freq := Tmp_Curve;
                           elsif Rel = 1 then
                              Preset.Stages (S).Voices (V_Idx).Vol_Left  := Tmp_Curve;
                              Preset.Stages (S).Voices (V_Idx).Vol_Right := Tmp_Curve;
                           elsif Rel = 2 then
                              Preset.Stages (S).Voices (V_Idx).Pitch_Left  := Tmp_Curve;
                              Preset.Stages (S).Voices (V_Idx).Pitch_Right := Tmp_Curve;
                           end if;
                        end;
                     end if;
                  end if;
               end;
            end loop;
         end;
      end loop;

      if not Header.Crlf_Stripped
        and then Offset <= Data'Length
        and then Natural (Rec_Len) <= Data'Length - Offset
      then
         Next_Offset := Offset + Natural (Rec_Len);
      else
         Next_Offset := Cur;
      end if;

      Status := Status_Ok;
   end Parse_V2_Preset;

   --  O(1)-stack skip helper used by Scan_Presets on CRLF-stripped files so
   --  scanning never allocates a ~3 MiB Bwg_Preset on the call stack.
   procedure Skip_Preset_Record
     (Data        : Byte_Array;
      Header      : Bwg_Header;
      Offset      : Natural;
      Next_Offset : out Natural;
      Status      : out Parse_Status)
   with Global  => null,
        Depends => ((Next_Offset, Status) => (Data, Header, Offset)),
        Pre     => Data'First = 0 and then Data'Length <= Max_Bwg_File_Size,
        Post    => (if Status = Status_Ok then Next_Offset > Offset and then Next_Offset <= Data'Length)
   is
      Is_V3       : constant Boolean := Header.Version = Version_3;
      Struct_Size : constant Natural := (if Is_V3 then 16#66C# else 16#514#);
      Stage_Off   : constant Natural := (if Is_V3 then 16#498# else 16#354#);
      Max_Stg     : constant Natural := (if Is_V3 then Max_Stages else Max_V2_Stages);
      Num_Stg     : Natural;
      Cur         : Natural;
      Found_Nul   : Boolean;
      Dummy_Curve : Bwg_Curve;
      Stage_NV    : array (Stage_Index) of Voice_Count := [others => 0];
   begin
      Next_Offset := Offset;

      if Data'Length < Struct_Size or else Offset > Data'Last - (Struct_Size - 1) then
         Status := Status_Corrupt_Record;
         return;
      end if;

      Num_Stg := Natural (Data (Offset + Stage_Off));
      if Num_Stg = 0 or else Num_Stg > Max_Stg then
         Status := Status_Corrupt_Record;
         return;
      end if;

      for S in 1 .. Num_Stg loop
         pragma Loop_Invariant (S <= Num_Stg and then Num_Stg <= Max_Stg);
         declare
            SO : constant Natural := Offset + 16#114# + (S - 1) * 16#24#;
            NV : constant Natural := Natural (Data (SO + 4));
         begin
            if NV > Max_Voices_Per_Stage then
               Status := Status_Corrupt_Record;
               return;
            end if;
            Stage_NV (S) := NV;
         end;
      end loop;

      Skip_CString_Desc (Data, Offset + Struct_Size, Cur, Found_Nul);
      if not Found_Nul then
         Status := Status_Corrupt_Record;
         return;
      end if;

      for S in 1 .. Num_Stg loop
         pragma Loop_Invariant (S <= Num_Stg and then Num_Stg <= Max_Stg);
         pragma Loop_Invariant (Cur > Offset and then Cur <= Data'Length);
         declare
            NV       : constant Voice_Count := Stage_NV (S);
            N_Curves : constant Natural     :=
              (if Is_V3 then 36 + NV * 14 else 6 + NV * 5);
            Curve_St : Parse_Status;
            Next_Cur : Natural;
         begin
            for C in 0 .. N_Curves - 1 loop
               pragma Loop_Invariant (Cur > Offset and then Cur <= Data'Length);
               if Is_V3 then
                  Read_V3_Curve (Data, Cur, False, Dummy_Curve, Next_Cur, Curve_St);
               else
                  Read_V2_Curve (Data, Cur, 1, False, Dummy_Curve, Next_Cur, Curve_St);
               end if;
               if Curve_St /= Status_Ok then
                  Status := Curve_St;
                  return;
               end if;
               Cur := Next_Cur;
            end loop;
         end;
      end loop;

      Next_Offset := Cur;
      Status      := Status_Ok;
   end Skip_Preset_Record;

   procedure Parse_Preset
     (Data        : Byte_Array;
      Header      : Bwg_Header;
      Offset      : Natural;
      Preset      : in out Bwg_Preset;
      Next_Offset : out Natural;
      Status      : out Parse_Status)
   is
   begin
      case Header.Version is
         when Version_3 =>
            Parse_V3_Preset (Data, Header, Offset, Preset, Next_Offset, Status);
         when Version_2 =>
            Parse_V2_Preset (Data, Header, Offset, Preset, Next_Offset, Status);
      end case;
   end Parse_Preset;

   procedure Scan_Presets
     (Data    : Byte_Array;
      Header  : Bwg_Header;
      Catalog : out Preset_Catalog;
      Status  : out Parse_Status)
   is
      Pos       : Natural := Header.Header_Size;
      Rec_Len   : U32;
      Flag      : Byte;
      Stage_Off : constant Natural :=
        (if Header.Version = Version_3 then 16#498# else 16#354#);
      Min_Rec   : constant Natural :=
        (if Header.Version = Version_3 then 16#66C# else 16#514#);
      Max_Stg   : constant Stage_Count :=
        (if Header.Version = Version_3 then Max_Stages else Max_V2_Stages);
   begin
      Catalog := (Count => 0, Truncated => False, Items => [others => <>]);

      if Data'Length <= Header.Header_Size then
         Status := Status_Empty_File;
         return;
      end if;

      while Pos < Data'Length and then Data'Length - Pos >= 5 loop
         pragma Loop_Invariant (Pos >= Header.Header_Size);
         pragma Loop_Invariant (Pos < Data'Length);
         pragma Loop_Invariant
           (for all I in 1 .. Catalog.Count =>
              Catalog.Items (I).Offset >= Header.Header_Size
              and then Catalog.Items (I).Offset < Pos
              and then Catalog.Items (I).Num_Stages >= 1);
         pragma Loop_Variant (Increases => Pos);

         Rec_Len := Read_U32_LE (Data, Pos);
         Flag    := Data (Pos + 4);

         if Rec_Len < 5 or else Rec_Len > 16#3768EB# then
            Status := Status_Corrupt_Record;
            return;
         end if;

         if Flag /= 0 then
            --  Deleted tombstone record
            if Rec_Len > U32 (Data'Length - Pos) then
               Status := Status_Corrupt_Record;
               return;
            end if;
            Pos := Pos + Natural (Rec_Len);
         elsif Data'Length - Pos < Min_Rec then
            Status := Status_Corrupt_Record;
            return;
         else
            declare
               Name : Bounded_Name;
               NS   : constant Natural := Natural (Data (Pos + Stage_Off));
            begin
               if NS = 0 or else NS > Max_Stg then
                  Status := Status_Corrupt_Record;
                  return;
               end if;

               Read_CString_Name (Data, Pos + 5, 255, Name);

               if Catalog.Count < Max_Catalog_Presets then
                  Catalog.Count := Catalog.Count + 1;
                  Catalog.Items (Catalog.Count) :=
                    (Offset     => Pos,
                     Name       => Name,
                     Num_Stages => NS);
               else
                  Catalog.Truncated := True;
               end if;
            end;

            --  If CRLF-stripped, advance via O(1)-stack Skip_Preset_Record
            --  so scanning never allocates ~3 MiB Bwg_Preset on the stack.
            if Header.Crlf_Stripped then
               declare
                  Next_Off : Natural;
                  P_Status : Parse_Status;
               begin
                  Skip_Preset_Record (Data, Header, Pos, Next_Off, P_Status);
                  if P_Status /= Status_Ok or else Next_Off <= Pos then
                     Status := Status_Corrupt_Record;
                     return;
                  end if;
                  Pos := Next_Off;
               end;
            elsif Rec_Len > U32 (Data'Length - Pos) then
               Status := Status_Corrupt_Record;
               return;
            else
               Pos := Pos + Natural (Rec_Len);
            end if;
         end if;
      end loop;

      if Catalog.Count = 0 then
         Status := Status_Empty_File;
      else
         Status := Status_Ok;
      end if;
   end Scan_Presets;

end Bwg_Parser;
