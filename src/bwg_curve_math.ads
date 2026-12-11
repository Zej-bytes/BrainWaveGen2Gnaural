pragma SPARK_Mode (On);

with Bwg_Types; use Bwg_Types;

package Bwg_Curve_Math is

   --  Evaluate a BWG curve at normalized position X in 0 .. 10_000,
   --  reproducing Bwgen.exe FUN_00401d10 using the 21x21 Shape_Table.
   function Eval_Curve (Curve : Bwg_Curve; X : Curve_X) return I32;

   --  Returns True if any control point in Curve has a non-zero value.
   function Curve_Has_Nonzero (Curve : Bwg_Curve) return Boolean;

   --  Clamp an I64 value into Volume_Bps (0 .. 10_000).
   function Clamp_Volume (V : I64) return Volume_Bps;

   --  Clamp an I64 value into Base_Freq_MHz_T (0 .. 20_000_000).
   function Clamp_Base_Freq (V : I64) return Base_Freq_MHz_T;

   --  Clamp an I64 value into Freq_MHz (-20_000_000 .. 20_000_000).
   function Clamp_Beat_Freq (V : I64) return Freq_MHz;

end Bwg_Curve_Math;
