pragma SPARK_Mode (On);

with Bwg_Types; use Bwg_Types;

package Gnaural_Xml is

   use type I64;

   Max_Xml_Chunk    : constant := 32_768;
   Max_Entry_Chunk  : constant := 256;
   Max_Safe_Stem    : constant := 100;
   subtype Xml_Buffer   is String (1 .. Max_Xml_Chunk);
   subtype Xml_Length   is Natural range 0 .. Max_Xml_Chunk;
   subtype Entry_Buffer is String (1 .. Max_Entry_Chunk);
   subtype Entry_Length is Natural range 0 .. Max_Entry_Chunk;

   --  Format a scaled integer (Scale = 1_000 for ms/mHz, 10_000 for volume bps)
   --  as a clean decimal string with '.' and no trailing fractional zeros.
   procedure Format_Scaled
     (Value : I64;
      Scale : Positive;
      Buf   : in out String;
      Last  : in out Natural)
   with Global  => null,
        Depends => ((Buf, Last) => (Value, Scale, Buf, Last)),
        Pre     => (Scale = 1_000 or else Scale = 10_000)
                   and then Buf'First = 1
                   and then Last <= Buf'Last
                   and then Buf'Last >= 64
                   and then Value >= -100_000_000_000
                   and then Value <= 100_000_000_000,
        Post    => Last >= Last'Old
                   and then Last <= Buf'Last
                   and then (if Last'Old <= Buf'Last - 26 then
                               Last > Last'Old and then Last <= Last'Old + 26);

   --  Format the XML header and <schedule> metadata elements.
   procedure Format_Schedule_Header
     (Schedule : Gnaural_Schedule;
      Buf      : out Xml_Buffer;
      Last     : out Xml_Length)
   with Global  => null,
        Depends => ((Buf, Last) => Schedule),
        Post    => Last > 0 and then Last < Max_Xml_Chunk;

   --  Format a <voice> opening block through <entries>.
   procedure Format_Voice_Header
     (Voice : Gnaural_Voice;
      Buf   : out Xml_Buffer;
      Last  : out Xml_Length)
   with Global  => null,
        Depends => ((Buf, Last) => Voice),
        Post    => Last > 0 and then Last < Max_Xml_Chunk;

   --  Format a single <entry .../> line for the given voice ID.
   --  Uses a compact 256-byte buffer instead of zeroing 32 KiB per entry.
   procedure Format_Entry
     (Parent_Id : Natural;
      Item      : Gnaural_Entry;
      Buf       : out Entry_Buffer;
      Last      : out Entry_Length)
   with Global  => null,
        Depends => ((Buf, Last) => (Parent_Id, Item)),
        Post    => Last > 0 and then Last < Max_Entry_Chunk;

   --  Sanitize a preset name into a safe cross-platform filename stem,
   --  guarding Windows reserved device names and path length bounds.
   procedure Sanitize_Filename
     (Name : Bounded_Name;
      Dst  : out Bounded_Name)
   with Global  => null,
        Depends => (Dst => Name),
        Post    => Dst.Len in 1 .. Max_Safe_Stem;

end Gnaural_Xml;
