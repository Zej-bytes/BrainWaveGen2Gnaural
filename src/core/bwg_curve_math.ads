pragma SPARK_Mode (On);

with Bwg_Types; use Bwg_Types;

package Bwg_Curve_Math is

   use type I32;
   use type I64;

   --  Evaluate a BWG curve at normalized position X in 0 .. 10_000,
   --  reproducing Bwgen.exe FUN_00401d10 using the 21x21 Shape_Table.
   function Eval_Curve (Curve : Bwg_Curve; X : Curve_X) return I32
   with Global => null,
        Post   => (if Curve.Count = 0 then
                     Eval_Curve'Result = 0
                   elsif Curve.Count = 1 or else X <= Curve.Points (1).X then
                     Eval_Curve'Result = Curve.Points (1).Value
                   elsif X >= Curve.Points (Curve.Count).X then
                     Eval_Curve'Result = Curve.Points (Curve.Count).Value);

   --  Returns True if any control point in Curve has a non-zero value.
   function Curve_Has_Nonzero (Curve : Bwg_Curve) return Boolean
   with Global => null,
        Post   => Curve_Has_Nonzero'Result =
                    (for some I in 1 .. Curve.Count => Curve.Points (I).Value /= 0);

   --  Clamp an I64 value into Volume_Bps (0 .. 10_000).
   function Clamp_Volume (V : I64) return Volume_Bps
   with Global => null,
        Post   => (if V <= 0 then Clamp_Volume'Result = 0
                   elsif V >= 10_000 then Clamp_Volume'Result = 10_000
                   else I64 (Clamp_Volume'Result) = V);

   --  Clamp an I64 value into Base_Freq_MHz_T (0 .. 20_000_000).
   function Clamp_Base_Freq (V : I64) return Base_Freq_MHz_T
   with Global => null,
        Post   => (if V <= 0 then Clamp_Base_Freq'Result = 0
                   elsif V >= Base_Freq_MHz_T'Last then Clamp_Base_Freq'Result = Base_Freq_MHz_T'Last
                   else Clamp_Base_Freq'Result = V);

   --  Clamp an I64 value into Freq_MHz (-20_000_000 .. 20_000_000).
   function Clamp_Beat_Freq (V : I64) return Freq_MHz
   with Global => null,
        Post   => (if V <= Freq_MHz'First then Clamp_Beat_Freq'Result = Freq_MHz'First
                   elsif V >= Freq_MHz'Last then Clamp_Beat_Freq'Result = Freq_MHz'Last
                   else Clamp_Beat_Freq'Result = V);

end Bwg_Curve_Math;
