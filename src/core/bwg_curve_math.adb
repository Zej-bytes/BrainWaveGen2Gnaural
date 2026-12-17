pragma SPARK_Mode (On);

package body Bwg_Curve_Math is

   subtype Safe_Val is I64 range -10_000_000_000 .. 10_000_000_000;
   subtype Safe_Num is I64 range 0 .. 10_000;
   subtype Safe_Den is I64 range 1 .. 10_000;

   function Lerp_Scaled
     (A   : Safe_Val;
      B   : Safe_Val;
      Num : Safe_Num;
      Den : Safe_Den) return Safe_Val
   with Pre => Num <= Den
   is
      D : constant I64 := B - A;
   begin
      return A + (D * Num) / Den;
   end Lerp_Scaled;

   function Clamp_I32 (V : I64) return I32 is
   begin
      if V < I64 (I32'First) then
         return I32'First;
      elsif V > I64 (I32'Last) then
         return I32'Last;
      else
         return I32 (V);
      end if;
   end Clamp_I32;

   function Eval_Curve (Curve : Bwg_Curve; X : Curve_X) return I32 is
      Last_Idx : Curve_Point_Index;
   begin
      if Curve.Count = 0 then
         return 0;
      end if;

      if Curve.Count = 1 then
         return Curve.Points (1).Value;
      end if;

      Last_Idx := Curve.Count;

      if X <= Curve.Points (1).X then
         return Curve.Points (1).Value;
      end if;

      if X >= Curve.Points (Last_Idx).X then
         return Curve.Points (Last_Idx).Value;
      end if;

      for I in Curve_Point_Index range 1 .. Last_Idx - 1 loop
         declare
            X0 : constant Curve_X := Curve.Points (I).X;
            X1 : constant Curve_X := Curve.Points (I + 1).X;
         begin
            if X0 <= X and then X < X1 then
               declare
                  DX    : constant I64 := I64 (X1) - I64 (X0);
                  Rel   : constant I64 := I64 (X) - I64 (X0);
                  Bin   : constant I64 := (Rel * 20) / DX;
                  Y0    : constant Safe_Val := I64 (Curve.Points (I).Value);
                  Y1    : constant Safe_Val := I64 (Curve.Points (I + 1).Value);
                  Sh    : constant Curve_Shape := Curve.Points (I).Shape;
                  B_Idx : constant Shape_Step :=
                    (if Bin < 0 then 0
                     elsif Bin > 19 then 19
                     else Shape_Step (Bin));
                  P0    : constant Safe_Num := I64 (Shape_Table (Sh, B_Idx));
                  P1    : constant Safe_Num := I64 (Shape_Table (Sh, B_Idx + 1));
                  V0    : constant Safe_Val := Lerp_Scaled (Y0, Y1, P0, 100);
                  V1    : constant Safe_Val := Lerp_Scaled (Y0, Y1, P1, 100);
                  Bin_X0 : constant I64 := (DX * I64 (B_Idx)) / 20;
                  Bin_X1 : constant I64 := (DX * I64 (B_Idx + 1)) / 20;
                  Bin_W  : constant I64 := Bin_X1 - Bin_X0;
                  Res    : I64;
               begin
                  if Bin_W > 0 and then Rel >= Bin_X0 and then Rel - Bin_X0 <= Bin_W then
                     Res := Lerp_Scaled (V0, V1, Rel - Bin_X0, Bin_W);
                  else
                     Res := V0;
                  end if;
                  return Clamp_I32 (Res);
               end;
            end if;
         end;
      end loop;

      return Curve.Points (Last_Idx).Value;
   end Eval_Curve;

   function Curve_Has_Nonzero (Curve : Bwg_Curve) return Boolean is
   begin
      for I in 1 .. Curve.Count loop
         pragma Loop_Invariant
           (for all J in 1 .. I - 1 => Curve.Points (J).Value = 0);
         if Curve.Points (I).Value /= 0 then
            return True;
         end if;
      end loop;
      return False;
   end Curve_Has_Nonzero;

   function Clamp_Volume (V : I64) return Volume_Bps is
   begin
      if V <= 0 then
         return 0;
      elsif V >= 10_000 then
         return 10_000;
      else
         return Volume_Bps (V);
      end if;
   end Clamp_Volume;

   function Clamp_Base_Freq (V : I64) return Base_Freq_MHz_T is
   begin
      if V <= 0 then
         return 0;
      elsif V >= Base_Freq_MHz_T'Last then
         return Base_Freq_MHz_T'Last;
      else
         return Base_Freq_MHz_T (V);
      end if;
   end Clamp_Base_Freq;

   function Clamp_Beat_Freq (V : I64) return Freq_MHz is
   begin
      if V <= Freq_MHz'First then
         return Freq_MHz'First;
      elsif V >= Freq_MHz'Last then
         return Freq_MHz'Last;
      else
         return Freq_MHz (V);
      end if;
   end Clamp_Beat_Freq;

end Bwg_Curve_Math;
