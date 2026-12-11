pragma SPARK_Mode (Off);

with Bwg_Types;     use Bwg_Types;
with Bwg_Wav_Synth; use Bwg_Wav_Synth;

package Bwg_File_IO is

   type Byte_Array_Access is access Byte_Array;

   procedure Free_Bytes (Ptr : in out Byte_Array_Access);

   --  Read an entire binary file into a 0-based heap-allocated Byte_Array.
   procedure Read_File_Bytes
     (Path    : String;
      Data    : out Byte_Array_Access;
      Success : out Boolean);

   --  Write a Gnaural_Schedule as a valid .gnaural XML file.
   procedure Write_Gnaural_File
     (Path     : String;
      Schedule : Gnaural_Schedule;
      Success  : out Boolean);

   --  Synthesize and stream a Bwg_Preset as a 16-bit stereo 44.1 kHz .wav file.
   procedure Write_Wav_File
     (Path        : String;
      Preset      : Bwg_Preset;
      Normalize   : Boolean;
      Max_Seconds : Natural;
      Plan        : out Wav_Render_Plan;
      Success     : out Boolean);

end Bwg_File_IO;
