pragma SPARK_Mode (On);

with Interfaces; use Interfaces;

package Bwg_Types is

   subtype Byte is Unsigned_8;
   type Byte_Array is array (Natural range <>) of Byte;

   subtype I32 is Integer_32;
   subtype U32 is Unsigned_32;
   subtype I64 is Integer_64;

   --  Bounded string sizes matching Bwgen.exe internal buffers
   Max_Name_Len : constant := 255;
   Max_Desc_Len : constant := 4096;

   subtype Name_Length is Natural range 0 .. Max_Name_Len;
   subtype Name_Buffer is String (1 .. Max_Name_Len);

   type Bounded_Name is record
      Data : Name_Buffer := [others => ' '];
      Len  : Name_Length := 0;
   end record;

   subtype Desc_Length is Natural range 0 .. Max_Desc_Len;
   subtype Desc_Buffer is String (1 .. Max_Desc_Len);

   type Bounded_Desc is record
      Data : Desc_Buffer := [others => ' '];
      Len  : Desc_Length := 0;
   end record;

   --  BWG format limits verified from Bwgen.exe
   Max_Bwg_File_Size       : constant := 64 * 1024 * 1024;
   Max_Stages              : constant := 25;
   Max_V2_Stages           : constant := 16;
   Max_Voices_Per_Stage    : constant := 10;
   Max_Curve_Points        : constant := 100;
   Max_Catalog_Presets     : constant := 256;
   Max_Repeat_Count        : constant := 10_000;
   Max_Multi_Stage_Repeats : constant := 200;
   Max_Single_Stage_Loops  : constant := 100_000;

   subtype Stage_Count  is Natural range 0 .. Max_Stages;
   subtype Stage_Index  is Positive range 1 .. Max_Stages;
   subtype Voice_Count  is Natural range 0 .. Max_Voices_Per_Stage;
   subtype Voice_Index  is Positive range 1 .. Max_Voices_Per_Stage;

   subtype Curve_Point_Count is Natural range 0 .. Max_Curve_Points;
   subtype Curve_Point_Index is Positive range 1 .. Max_Curve_Points;
   subtype Curve_X           is Integer range 0 .. 10_000;
   subtype Curve_Shape       is Integer range 0 .. 20;

   type Bwg_Point is record
      Value : I32         := 0;
      X     : Curve_X     := 0;
      Shape : Curve_Shape := 10;  --  10 = linear
   end record;

   type Bwg_Point_Array is array (Curve_Point_Index) of Bwg_Point;

   type Bwg_Curve is record
      Count    : Curve_Point_Count := 0;
      Split_LR : Boolean           := False;
      Points   : Bwg_Point_Array   := [others => (0, 0, 10)];
   end record;

   --  Audio-relevant curves for each BWGen binaural voice
   type Bwg_Voice_Curves is record
      Beat_Freq        : Bwg_Curve;  --  mHz (Hz * 1000), signed
      Pitch_Left       : Bwg_Curve;  --  cHz (Hz * 100); Split_LR indicates independent R pitch
      Pitch_Right      : Bwg_Curve;  --  cHz (Hz * 100)
      Vol_Left         : Bwg_Curve;  --  basis points (0 .. 10_000 = 0% .. 100%)
      Vol_Right        : Bwg_Curve;  --  basis points (0 .. 10_000 = 0% .. 100%)
      Mod_Depth_Left   : Bwg_Curve;  --  basis points (0 .. 10_000 = 0% .. 100%)
      Mod_Depth_Right  : Bwg_Curve;  --  basis points (0 .. 10_000 = 0% .. 100%)
      Mod_Period_Left  : Bwg_Curve;  --  microseconds (0 .. 10_000_000)
      Mod_Period_Right : Bwg_Curve;  --  microseconds (0 .. 10_000_000)
   end record;

   type Bwg_Voice_Array is array (Voice_Index) of Bwg_Voice_Curves;

   type Bwg_Stage is record
      Num_Voices             : Voice_Count := 0;
      Duration_Centimin      : U32         := 0;  --  0.01 min = 600 ms
      Repeat_Count           : U32         := 1;
      Bg_Vol_Left            : Bwg_Curve;
      Bg_Vol_Right           : Bwg_Curve;
      Noise_Vol_Left         : Bwg_Curve;
      Noise_Vol_Right        : Bwg_Curve;
      Noise_Smoothness_Left  : Bwg_Curve;  --  0 = white, 5_000 = pink, 10_000 = brown
      Noise_Smoothness_Right : Bwg_Curve;
      Noise_Mod_Depth_Left   : Bwg_Curve;  --  basis points (0 .. 10_000)
      Noise_Mod_Depth_Right  : Bwg_Curve;  --  basis points (0 .. 10_000)
      Noise_Mod_Period_Left  : Bwg_Curve;  --  microseconds (0 .. 10_000_000)
      Noise_Mod_Period_Right : Bwg_Curve;  --  microseconds (0 .. 10_000_000)
      Voices                 : Bwg_Voice_Array;
   end record;

   type Bwg_Stage_Array is array (Stage_Index) of Bwg_Stage;

   Bg_Id_None : constant U32 := 16#0400#;
   Bg_Id_Wav  : constant U32 := 16#0401#;

   type Bwg_Preset is record
      Name               : Bounded_Name;
      Description        : Bounded_Desc;
      Num_Stages         : Stage_Count := 0;
      Continue_After_End : Boolean     := False;
      Bg_Id              : U32         := Bg_Id_None;
      Bg_Name            : Bounded_Name;
      Stages             : Bwg_Stage_Array;
   end record;

   --  File header information
   type Bwg_Version is (Version_2, Version_3);

   type Bwg_Header is record
      Version       : Bwg_Version := Version_3;
      App_Version   : U32         := 0;
      Header_Size   : Natural     := 136;
      Crlf_Stripped : Boolean     := False;
   end record;

   type Preset_Catalog_Item is record
      Offset     : Natural     := 0;
      Name       : Bounded_Name;
      Num_Stages : Stage_Count := 0;
   end record;

   subtype Catalog_Count is Natural range 0 .. Max_Catalog_Presets;
   subtype Catalog_Index is Positive range 1 .. Max_Catalog_Presets;
   type Catalog_Array is array (Catalog_Index) of Preset_Catalog_Item;

   type Preset_Catalog is record
      Count     : Catalog_Count := 0;
      Truncated : Boolean       := False;
      Items     : Catalog_Array;
   end record;

   --  Exact 21 x 21 curve shape lookup table extracted from Bwgen.exe (VA 0x004496D4)
   subtype Shape_Step is Integer range 0 .. 20;
   subtype Shape_Percent is Integer range 0 .. 100;
   type Shape_Table_Type is array (Curve_Shape, Shape_Step) of Shape_Percent;

   Shape_Table : constant Shape_Table_Type :=
     [ 0 => [  0,   0,   0,   0,   0,   0,   0,   0,   1,   1,   2,   2,   3,   3,   4,   5,   7,  10,  15,  35, 100],
       1 => [  0,   0,   0,   0,   0,   1,   1,   2,   2,   3,   3,   4,   5,   6,   8,  10,  13,  18,  28,  45, 100],
       2 => [  0,   0,   0,   0,   1,   1,   2,   2,   3,   4,   5,   6,   7,   9,  12,  16,  20,  25,  35,  55, 100],
       3 => [  0,   0,   0,   0,   1,   2,   3,   3,   4,   5,   7,   9,  11,  14,  18,  23,  28,  35,  44,  63, 100],
       4 => [  0,   0,   0,   1,   2,   3,   4,   5,   7,   9,  11,  14,  17,  21,  25,  30,  36,  43,  53,  70, 100],
       5 => [  0,   0,   1,   2,   3,   4,   5,   7,  10,  13,  16,  19,  23,  28,  33,  38,  45,  54,  64,  79, 100],
       6 => [  0,   0,   1,   2,   4,   6,   9,  12,  15,  18,  22,  26,  30,  35,  40,  46,  53,  59,  68,  81, 100],
       7 => [  0,   1,   2,   4,   6,   9,  12,  16,  19,  23,  28,  33,  38,  43,  48,  54,  60,  66,  74,  85, 100],
       8 => [  0,   2,   4,   7,  10,  13,  17,  22,  26,  31,  36,  40,  45,  50,  55,  61,  67,  73,  80,  88, 100],
       9 => [  0,   2,   6,  10,  15,  19,  23,  27,  33,  38,  43,  48,  53,  58,  63,  68,  74,  79,  85,  92, 100],
      10 => [  0,   5,  10,  15,  20,  25,  30,  35,  40,  45,  50,  55,  60,  65,  70,  75,  80,  85,  90,  95, 100],
      11 => [  0,   8,  15,  21,  26,  32,  37,  42,  47,  52,  57,  62,  67,  73,  77,  81,  85,  90,  94,  98, 100],
      12 => [  0,  12,  20,  27,  33,  39,  45,  50,  55,  60,  64,  69,  74,  78,  83,  87,  90,  93,  96,  98, 100],
      13 => [  0,  15,  26,  33,  40,  46,  52,  57,  62,  67,  72,  77,  81,  84,  88,  91,  94,  96,  98,  99, 100],
      14 => [  0,  19,  32,  41,  47,  54,  60,  65,  70,  74,  78,  82,  85,  88,  91,  94,  96,  98,  99, 100, 100],
      15 => [  0,  21,  36,  46,  55,  62,  67,  72,  77,  81,  84,  87,  90,  93,  95,  96,  97,  98,  99, 100, 100],
      16 => [  0,  30,  47,  57,  64,  70,  75,  79,  83,  86,  89,  91,  93,  95,  96,  97,  98,  99, 100, 100, 100],
      17 => [  0,  37,  56,  65,  72,  77,  82,  86,  89,  91,  93,  95,  96,  97,  97,  98,  99, 100, 100, 100, 100],
      18 => [  0,  45,  65,  75,  80,  84,  88,  91,  93,  94,  95,  96,  97,  98,  98,  99,  99, 100, 100, 100, 100],
      19 => [  0,  55,  72,  82,  87,  90,  92,  94,  95,  96,  97,  97,  98,  98,  99,  99, 100, 100, 100, 100, 100],
      20 => [  0,  65,  85,  90,  93,  95,  96,  97,  97,  98,  98,  99,  99, 100, 100, 100, 100, 100, 100, 100, 100]];

   --  Gnaural schedule model (exact fixed-point integer units)
   Max_Gnaural_Voices    : constant := 12;   --  up to 10 binaural + 1 pink noise + 1 audio file
   Max_Entries_Per_Voice : constant := 2048;

   subtype Gnaural_Voice_Count is Natural range 0 .. Max_Gnaural_Voices;
   subtype Gnaural_Voice_Index is Positive range 1 .. Max_Gnaural_Voices;
   subtype Gnaural_Entry_Count is Natural range 0 .. Max_Entries_Per_Voice;
   subtype Gnaural_Entry_Index is Positive range 1 .. Max_Entries_Per_Voice;

   subtype Volume_Bps      is Integer range 0 .. 10_000;
   subtype Freq_MHz        is I64 range -20_000_000 .. 20_000_000;
   subtype Base_Freq_MHz_T is I64 range 0 .. 20_000_000;
   subtype Duration_Ms_T   is I64 range 0 .. 86_400_000_000; -- up to 1000 days in ms

   --  Voice type IDs verified directly from Gnaural 1.0.20110606
   type Gnaural_Voice_Kind is
     (Voice_Binaural,     --  0: Binaural Beat
      Voice_Pink_Noise,   --  1: Pink Noise
      Voice_Audio_File);  --  2: External Audio File

   function Voice_Kind_Code (Kind : Gnaural_Voice_Kind) return Natural is
     (case Kind is
         when Voice_Binaural   => 0,
         when Voice_Pink_Noise => 1,
         when Voice_Audio_File => 2)
   with Global => null;

   type Gnaural_Entry is record
      Duration_Ms   : Duration_Ms_T   := 0;
      Vol_Left_Bps  : Volume_Bps      := 0;
      Vol_Right_Bps : Volume_Bps      := 0;
      Beat_Freq_MHz : Freq_MHz        := 0;
      Base_Freq_MHz : Base_Freq_MHz_T := 0;
   end record;

   type Gnaural_Entry_Array is array (Gnaural_Entry_Index) of Gnaural_Entry;

   type Gnaural_Voice is record
      Id          : Natural             := 0;
      Kind        : Gnaural_Voice_Kind  := Voice_Binaural;
      Description : Bounded_Name;
      Entry_Count : Gnaural_Entry_Count := 0;
      Entries     : Gnaural_Entry_Array;
   end record;

   type Gnaural_Voice_Array is array (Gnaural_Voice_Index) of Gnaural_Voice;

   type Gnaural_Schedule is record
      Title                 : Bounded_Name;
      Description           : Bounded_Desc;
      Total_Time_Ms         : Duration_Ms_T       := 0;
      Loops                 : Positive            := 1;
      Voice_Count           : Gnaural_Voice_Count := 0;
      Total_Entry_Count     : Natural             := 0;
      Breakpoints_Truncated : Boolean             := False;
      Voices                : Gnaural_Voice_Array;
   end record;

   type Parse_Status is
     (Status_Ok,
      Status_Too_Short,
      Status_Invalid_Header,
      Status_Unsupported_Version,
      Status_Corrupt_Record,
      Status_Corrupt_Curve,
      Status_Out_Of_Range,
      Status_Empty_File);

   type Convert_Status is
     (Convert_Ok,
      Convert_No_Stages,
      Convert_No_Voices,
      Convert_Zero_Duration,
      Convert_Too_Many_Entries);

end Bwg_Types;
