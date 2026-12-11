pragma SPARK_Mode (On);

with Interfaces; use Interfaces;
with Bwg_Types;  use Bwg_Types;

package Gnaural_Xml is

   Max_Xml_Chunk : constant := 32_768;
   subtype Xml_Buffer is String (1 .. Max_Xml_Chunk);
   subtype Xml_Length is Natural range 0 .. Max_Xml_Chunk;

   --  Format a scaled integer (Scale = 1_000 for ms/mHz, 10_000 for volume bps)
   --  as a clean decimal string with '.' and no trailing fractional zeros.
   procedure Format_Scaled
     (Value : I64;
      Scale : Positive;
      Buf   : in out String;
      Last  : in out Natural)
   with Pre => (Scale = 1_000 or else Scale = 10_000)
               and then Buf'First = 1
               and then Last <= Buf'Last
               and then Buf'Last >= 64
               and then Value >= -100_000_000_000
               and then Value <= 100_000_000_000,
        Post => Last <= Buf'Last;

   --  Format the XML header and <schedule> metadata elements.
   procedure Format_Schedule_Header
     (Schedule : Gnaural_Schedule;
      Buf      : out Xml_Buffer;
      Last     : out Xml_Length);

   --  Format a <voice> opening block through <entries>.
   procedure Format_Voice_Header
     (Voice : Gnaural_Voice;
      Buf   : out Xml_Buffer;
      Last  : out Xml_Length);

   --  Format a single <entry .../> line for the given voice ID.
   procedure Format_Entry
     (Parent_Id : Natural;
      Item      : Gnaural_Entry;
      Buf       : out Xml_Buffer;
      Last      : out Xml_Length);

   --  Sanitize a preset name into a safe cross-platform filename stem.
   procedure Sanitize_Filename
     (Name : Bounded_Name;
      Dst  : out Bounded_Name);

end Gnaural_Xml;
