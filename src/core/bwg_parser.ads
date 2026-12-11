pragma SPARK_Mode (On);

with Bwg_Types; use Bwg_Types;

package Bwg_Parser is

   --  Parse and validate the BWG file header (supports v3 standard 0x88,
   --  v3 CRLF-stripped 0x87, and v2 0x88 / 0x87).
   procedure Parse_Header
     (Data   : Byte_Array;
      Header : out Bwg_Header;
      Status : out Parse_Status)
   with Global => null,
        Pre    => Data'First = 0
                  and then Data'Length <= Max_Bwg_File_Size,
        Post   => (if Status = Status_Ok then Header.Header_Size in 135 .. 136);

   --  Scan all active (non-deleted) presets in Data and record their byte offsets.
   procedure Scan_Presets
     (Data    : Byte_Array;
      Header  : Bwg_Header;
      Catalog : out Preset_Catalog;
      Status  : out Parse_Status)
   with Global => null,
        Pre    => Data'First = 0
                  and then Data'Length <= Max_Bwg_File_Size
                  and then Header.Header_Size in 135 .. 136,
        Post   => (if Status = Status_Ok then Catalog.Count >= 1);

   --  Parse a single active preset starting at byte Offset.
   --  Returns Next_Offset pointing to the byte immediately after this preset.
   procedure Parse_Preset
     (Data        : Byte_Array;
      Header      : Bwg_Header;
      Offset      : Natural;
      Preset      : in out Bwg_Preset;
      Next_Offset : out Natural;
      Status      : out Parse_Status)
   with Global => null,
        Pre    => Data'First = 0
                  and then Data'Length <= Max_Bwg_File_Size
                  and then Header.Header_Size in 135 .. 136,
        Post   => (if Status = Status_Ok then Next_Offset <= Data'Length);

end Bwg_Parser;
