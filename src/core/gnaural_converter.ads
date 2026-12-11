pragma SPARK_Mode (On);

with Interfaces; use type Interfaces.Integer_64;
with Bwg_Types;  use Bwg_Types;

package Gnaural_Converter is

   --  Convert a parsed BWG preset into a Gnaural schedule.
   --  When Normalize_Volume is True, per-voice volumes are divided by the
   --  number of active Gnaural voices (matching Bwgen.exe mixer scaling) so
   --  multi-voice presets do not clip during Gnaural playback.
   procedure Convert_Preset
     (Preset           : Bwg_Preset;
      Normalize_Volume : Boolean;
      Schedule         : in out Gnaural_Schedule;
      Status           : out Convert_Status)
   with Global => null,
        Post   => (if Status = Convert_Ok then
                     Schedule.Voice_Count >= 1
                     and then Schedule.Total_Time_Ms > 0);

   --  Compute total playback duration of a preset in milliseconds (for display).
   --  When For_Gnaural_Schedule is True, multi-stage repeat counts use the same
   --  unroll cap (Max_Multi_Stage_Repeats) as Convert_Preset so displayed
   --  durations match exported .gnaural schedules.
   function Preset_Duration_Ms
     (Preset               : Bwg_Preset;
      For_Gnaural_Schedule : Boolean := False) return Duration_Ms_T
   with Global => null;

end Gnaural_Converter;
