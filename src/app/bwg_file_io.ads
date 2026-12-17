pragma SPARK_Mode (Off);

with Ada.Strings.Unbounded; use Ada.Strings.Unbounded;
with Bwg_App_Common;        use Bwg_App_Common;
with Bwg_Types;             use Bwg_Types;
with Bwg_Wav_Synth;         use Bwg_Wav_Synth;

package Bwg_File_IO is

   type Byte_Array_Access is access Byte_Array;

   procedure Free_Bytes (Ptr : in out Byte_Array_Access);

   --  Read an entire binary file into a 0-based heap-allocated Byte_Array
   --  using a fixed 64 KiB stack streaming buffer (safe for files up to 64 MiB).
   procedure Read_File_Bytes
     (Path    : String;
      Data    : out Byte_Array_Access;
      Success : out Boolean);

   --  Atomically write a Gnaural_Schedule as a valid .gnaural XML file
   --  (writes to unique temporary file and atomically replaces destination).
   procedure Write_Gnaural_File
     (Path     : String;
      Schedule : Gnaural_Schedule;
      Success  : out Boolean;
      Job_Id   : Natural          := 0;
      Err_Msg  : out Unbounded_String);

   procedure Write_Gnaural_File
     (Path     : String;
      Schedule : Gnaural_Schedule;
      Success  : out Boolean);

   --  Synthesize and atomically stream a Bwg_Preset as a 16-bit stereo 44.1 kHz
   --  .wav file. Supports cooperative cancellation via optional Cancel token.
   procedure Write_Wav_File
     (Path        : String;
      Preset      : Bwg_Preset;
      Normalize   : Boolean;
      Max_Seconds : Natural;
      Plan        : out Wav_Render_Plan;
      Success     : out Boolean;
      Cancel      : Cancel_Token_Access := null;
      Job_Id      : Natural             := 0;
      Err_Msg     : out Unbounded_String);

   procedure Write_Wav_File
     (Path        : String;
      Preset      : Bwg_Preset;
      Normalize   : Boolean;
      Max_Seconds : Natural;
      Plan        : out Wav_Render_Plan;
      Success     : out Boolean;
      Cancel      : Cancel_Token_Access := null);

   --  Shared preset-to-file export routine reused by CLI, GUI, and worker pool.
   procedure Convert_Preset_To_File
     (Preset      : Bwg_Preset;
      Schedule    : in out Gnaural_Schedule;
      Out_Path    : String;
      Fmt         : Export_Format;
      Normalize   : Boolean;
      Max_Seconds : Natural;
      Result      : out Convert_Result;
      Cancel      : Cancel_Token_Access := null;
      Job_Id      : Natural             := 0);

end Bwg_File_IO;
