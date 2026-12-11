pragma SPARK_Mode (On);

with Bwg_Types; use Bwg_Types;

package Gnaural_Converter is

   --  Convert a parsed BWG preset into a Gnaural schedule.
   --  When Normalize_Volume is True, per-voice volumes are divided by the
   --  number of active Gnaural voices (matching Bwgen.exe mixer scaling) so
   --  multi-voice presets do not clip during Gnaural playback.
   procedure Convert_Preset
     (Preset           : Bwg_Preset;
      Normalize_Volume : Boolean;
      Schedule         : out Gnaural_Schedule;
      Status           : out Convert_Status);

   --  Compute total playback duration of a preset in milliseconds (for display).
   function Preset_Duration_Ms (Preset : Bwg_Preset) return Duration_Ms_T;

end Gnaural_Converter;
