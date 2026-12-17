pragma SPARK_Mode (On);

package body Gnaural_Xml is

   --  Windows-1252 bytes 128 .. 159 mapped to Unicode code points (0 = undefined)
   subtype Cp1252_High is Natural range 128 .. 159;
   Cp1252_Unicode : constant array (Cp1252_High) of Natural :=
     [128 => 16#20AC#, 129 => 0,        130 => 16#201A#, 131 => 16#0192#,
      132 => 16#201E#, 133 => 16#2026#, 134 => 16#2020#, 135 => 16#2021#,
      136 => 16#02C6#, 137 => 16#2030#, 138 => 16#0160#, 139 => 16#2039#,
      140 => 16#0152#, 141 => 0,        142 => 16#017D#, 143 => 0,
      144 => 0,        145 => 16#2018#, 146 => 16#2019#, 147 => 16#201C#,
      148 => 16#201D#, 149 => 16#2022#, 150 => 16#2013#, 151 => 16#2014#,
      152 => 16#02DC#, 153 => 16#2122#, 154 => 16#0161#, 155 => 16#203A#,
      156 => 16#0153#, 157 => 0,        158 => 16#017E#, 159 => 16#0178#];

   LF : constant Character := Character'Val (10);

   procedure Append_Char
     (Buf  : in out String;
      Last : in out Natural;
      Ch   : Character)
   with Global  => null,
        Depends => (Buf  => (Buf, Last, Ch),
                    Last => (Buf, Last)),
        Pre     => Buf'First = 1 and then Last <= Buf'Last,
        Post    => Last >= Last'Old
                   and then Last <= Buf'Last
                   and then (if Last'Old < Buf'Last then Last = Last'Old + 1)
   is
   begin
      if Last < Buf'Last then
         Last := Last + 1;
         Buf (Last) := Ch;
      end if;
   end Append_Char;

   procedure Append_Str
     (Buf  : in out String;
      Last : in out Natural;
      S    : String)
   with Global  => null,
        Depends => ((Buf, Last) => (Buf, Last, S)),
        Pre     => Buf'First = 1
                   and then Last <= Buf'Last
                   and then S'Length <= 4_096,
        Post    => Last >= Last'Old
                   and then Last <= Buf'Last
                   and then (if S'Length <= Buf'Last - Last'Old then
                               Last = Last'Old + S'Length)
   is
   begin
      for I in S'Range loop
         pragma Loop_Invariant (Last >= Last'Loop_Entry);
         pragma Loop_Invariant (Last <= Buf'Last);
         pragma Loop_Invariant
           (if S'Length <= Buf'Last - Last'Loop_Entry then
              Last = Last'Loop_Entry + (I - S'First));
         Append_Char (Buf, Last, S (I));
      end loop;
   end Append_Str;

   procedure Append_Natural
     (Buf  : in out String;
      Last : in out Natural;
      Val  : I64)
   with Global  => null,
        Depends => ((Buf, Last) => (Buf, Last, Val)),
        Pre     => Buf'First = 1
                   and then Last <= Buf'Last
                   and then Val >= 0,
        Post    => Last >= Last'Old
                   and then Last <= Buf'Last
                   and then (if Last'Old <= Buf'Last - 20 then
                               Last > Last'Old and then Last <= Last'Old + 20)
   is
      Digits_Buf : String (1 .. 20) := [others => '0'];
      Len        : Natural := 0;
      Cur        : I64 := Val;
   begin
      if Cur = 0 then
         Append_Char (Buf, Last, '0');
         return;
      end if;

      while Cur > 0 and then Len < 20 loop
         pragma Loop_Variant (Decreases => Cur);
         declare
            D : constant Natural := Natural (Cur mod 10);
         begin
            Len := Len + 1;
            Digits_Buf (Len) := Character'Val (Character'Pos ('0') + D);
            Cur := Cur / 10;
         end;
      end loop;

      for I in reverse 1 .. Len loop
         pragma Loop_Invariant (Last >= Last'Loop_Entry);
         pragma Loop_Invariant (Last <= Buf'Last);
         pragma Loop_Invariant
           (if Last'Loop_Entry <= Buf'Last - 20 then
              Last = Last'Loop_Entry + (Len - I));
         Append_Char (Buf, Last, Digits_Buf (I));
      end loop;
   end Append_Natural;

   procedure Append_Xml_Code_Point
     (Buf  : in out String;
      Last : in out Natural;
      Code : Positive)
   with Global  => null,
        Depends => ((Buf, Last) => (Buf, Last, Code)),
        Pre     => Buf'First = 1
                   and then Last <= Buf'Last
                   and then Code <= 9_999,
        Post    => Last >= Last'Old
                   and then Last <= Buf'Last
                   and then (if Last'Old <= Buf'Last - 7 then
                               Last <= Last'Old + 7)
   is
      C : Natural := Code;
      D : String (1 .. 4) := [others => '0'];
      N : Natural := 0;
   begin
      Append_Str (Buf, Last, "&#");
      while C > 0 and then N < 4 loop
         pragma Loop_Variant (Decreases => C);
         N := N + 1;
         D (N) := Character'Val (Character'Pos ('0') + (C mod 10));
         C := C / 10;
      end loop;
      for K in reverse 1 .. N loop
         pragma Loop_Invariant (Last >= Last'Loop_Entry);
         pragma Loop_Invariant (Last <= Buf'Last);
         pragma Loop_Invariant
           (if Last'Loop_Entry <= Buf'Last - 5 then
              Last = Last'Loop_Entry + (N - K));
         Append_Char (Buf, Last, D (K));
      end loop;
      Append_Char (Buf, Last, ';');
   end Append_Xml_Code_Point;

   procedure Append_Xml_Escaped
     (Buf  : in out String;
      Last : in out Natural;
      S    : String)
   with Global  => null,
        Depends => ((Buf, Last) => (Buf, Last, S)),
        Pre     => Buf'First = 1
                   and then Last <= Buf'Last
                   and then S'Length <= Max_Desc_Len,
        Post    => Last >= Last'Old
                   and then Last <= Buf'Last
                   and then (if S'Length * 7 <= Buf'Last - Last'Old then
                               Last <= Last'Old + S'Length * 7)
   is
   begin
      for I in S'Range loop
         pragma Loop_Invariant (Last >= Last'Loop_Entry);
         pragma Loop_Invariant (Last <= Buf'Last);
         pragma Loop_Invariant
           (if S'Length * 7 <= Buf'Last - Last'Loop_Entry then
              Last <= Last'Loop_Entry + (I - S'First) * 7);
         declare
            Ch  : constant Character := S (I);
            Pos : constant Natural   := Character'Pos (Ch);
         begin
            case Ch is
               when '&' =>
                  Append_Str (Buf, Last, "&amp;");
               when '<' =>
                  Append_Str (Buf, Last, "&lt;");
               when '>' =>
                  Append_Str (Buf, Last, "&gt;");
               when '"' =>
                  Append_Str (Buf, Last, "&quot;");
               when ''' =>
                  Append_Str (Buf, Last, "&apos;");
               when others =>
                  --  Emit printable ASCII, tab, and LF; drop CR (CRLF -> LF) and control bytes
                  if Pos /= 13 then
                     if (Pos >= 32 and then Pos <= 126) or else Pos = 9 or else Pos = 10 then
                        Append_Char (Buf, Last, Ch);
                     elsif Pos in Cp1252_High then
                        declare
                           Uni : constant Natural := Cp1252_Unicode (Pos);
                        begin
                           if Uni > 0 then
                              Append_Xml_Code_Point (Buf, Last, Uni);
                           end if;
                        end;
                     elsif Pos >= 160 then
                        --  Encode Latin-1 characters as XML numeric character reference &#NNN;
                        Append_Xml_Code_Point (Buf, Last, Pos);
                     end if;
                  end if;
            end case;
         end;
      end loop;
   end Append_Xml_Escaped;

   procedure Format_Scaled
     (Value : I64;
      Scale : Positive;
      Buf   : in out String;
      Last  : in out Natural)
   is
      Neg       : constant Boolean := Value < 0;
      Abs_Val   : constant I64     := (if Neg then -Value else Value);
      S64       : constant I64     := I64 (Scale);
      Whole     : constant I64     := Abs_Val / S64;
      Frac      : constant I64     := Abs_Val mod S64;
      Frac_Digs : constant Natural := (if Scale = 1_000 then 3 else 4);
      Frac_Str  : String (1 .. 4)  := [others => '0'];
      Rem_F     : I64              := Frac;
      Trim_End  : Natural          := Frac_Digs;
   begin
      if Neg and then Abs_Val > 0 then
         Append_Char (Buf, Last, '-');
      end if;

      Append_Natural (Buf, Last, Whole);

      if Frac > 0 then
         for I in reverse 1 .. Frac_Digs loop
            pragma Loop_Invariant (Rem_F >= 0);
            declare
               D : constant Natural := Natural (Rem_F mod 10);
            begin
               Frac_Str (I) := Character'Val (Character'Pos ('0') + D);
               Rem_F        := Rem_F / 10;
            end;
         end loop;

         while Trim_End > 0 and then Frac_Str (Trim_End) = '0' loop
            pragma Loop_Invariant (Trim_End <= Frac_Digs);
            pragma Loop_Variant (Decreases => Trim_End);
            Trim_End := Trim_End - 1;
         end loop;

         if Trim_End > 0 then
            Append_Char (Buf, Last, '.');
            for I in 1 .. Trim_End loop
               pragma Loop_Invariant (Last >= Last'Loop_Entry);
               pragma Loop_Invariant (Last <= Buf'Last);
               pragma Loop_Invariant
                 (if Last'Loop_Entry <= Buf'Last - 4 then
                    Last = Last'Loop_Entry + (I - 1));
               Append_Char (Buf, Last, Frac_Str (I));
            end loop;
         end if;
      end if;
   end Format_Scaled;

   procedure Format_Schedule_Header
     (Schedule : Gnaural_Schedule;
      Buf      : out Xml_Buffer;
      Last     : out Xml_Length)
   is
   begin
      Buf  := [others => ' '];
      Last := 0;

      Append_Str (Buf, Last, "<?xml version=""1.0""?>" & LF);
      Append_Str (Buf, Last, "<!-- Converted from BrainWave Generator (.bwg) by bwg2gnaural -->" & LF);
      Append_Str (Buf, Last, "<schedule>" & LF);
      Append_Str (Buf, Last, "<gnauralfile_version>1.20101006</gnauralfile_version>" & LF);
      Append_Str (Buf, Last, "<gnaural_version>1.0.20110606</gnaural_version>" & LF);
      Append_Str (Buf, Last, "<date>Converted by bwg2gnaural</date>" & LF);

      Append_Str (Buf, Last, "<title>");
      if Schedule.Title.Len > 0 then
         Append_Xml_Escaped (Buf, Last, Schedule.Title.Data (1 .. Schedule.Title.Len));
      else
         Append_Str (Buf, Last, "Untitled BWG Preset");
      end if;
      Append_Str (Buf, Last, "</title>" & LF);

      Append_Str (Buf, Last, "<schedule_description>");
      if Schedule.Description.Len > 0 then
         Append_Xml_Escaped
           (Buf, Last, Schedule.Description.Data (1 .. Schedule.Description.Len));
      else
         Append_Str (Buf, Last, "Converted from BrainWave Generator preset");
      end if;
      Append_Str (Buf, Last, "</schedule_description>" & LF);

      Append_Str (Buf, Last, "<author>BrainWave Generator (bwg2gnaural)</author>" & LF);

      Append_Str (Buf, Last, "<totaltime>");
      Format_Scaled (I64 (Schedule.Total_Time_Ms), 1_000, Buf, Last);
      Append_Str (Buf, Last, "</totaltime>" & LF);

      Append_Str (Buf, Last, "<voicecount>");
      Append_Natural (Buf, Last, I64 (Schedule.Voice_Count));
      Append_Str (Buf, Last, "</voicecount>" & LF);

      Append_Str (Buf, Last, "<totalentrycount>");
      Append_Natural (Buf, Last, I64 (Schedule.Total_Entry_Count));
      Append_Str (Buf, Last, "</totalentrycount>" & LF);

      Append_Str (Buf, Last, "<loops>");
      Append_Natural (Buf, Last, I64 (Schedule.Loops));
      Append_Str (Buf, Last, "</loops>" & LF);

      Append_Str (Buf, Last, "<overallvolume_left>1</overallvolume_left>" & LF);
      Append_Str (Buf, Last, "<overallvolume_right>1</overallvolume_right>" & LF);
      Append_Str (Buf, Last, "<stereoswap>0</stereoswap>" & LF);
      Append_Str (Buf, Last, "<graphview>1</graphview>" & LF);
   end Format_Schedule_Header;

   procedure Format_Voice_Header
     (Voice : Gnaural_Voice;
      Buf   : out Xml_Buffer;
      Last  : out Xml_Length)
   is
   begin
      Buf  := [others => ' '];
      Last := 0;

      Append_Str (Buf, Last, "<voice>" & LF);
      Append_Str (Buf, Last, "<description>");
      if Voice.Description.Len > 0 then
         Append_Xml_Escaped (Buf, Last, Voice.Description.Data (1 .. Voice.Description.Len));
      else
         Append_Str (Buf, Last, "Voice");
      end if;
      Append_Str (Buf, Last, "</description>" & LF);

      Append_Str (Buf, Last, "<id>");
      Append_Natural (Buf, Last, I64 (Voice.Id));
      Append_Str (Buf, Last, "</id>" & LF);

      Append_Str (Buf, Last, "<type>");
      Append_Natural (Buf, Last, I64 (Voice_Kind_Code (Voice.Kind)));
      Append_Str (Buf, Last, "</type>" & LF);

      Append_Str (Buf, Last, "<voice_state>");
      Append_Natural (Buf, Last, (if Voice.Id = 0 then 1 else 0));
      Append_Str (Buf, Last, "</voice_state>" & LF);

      Append_Str (Buf, Last, "<voice_hide>0</voice_hide>" & LF);
      Append_Str (Buf, Last, "<voice_mute>0</voice_mute>" & LF);
      Append_Str (Buf, Last, "<voice_mono>0</voice_mono>" & LF);

      Append_Str (Buf, Last, "<entrycount>");
      Append_Natural (Buf, Last, I64 (Voice.Entry_Count));
      Append_Str (Buf, Last, "</entrycount>" & LF);

      Append_Str (Buf, Last, "<entries>" & LF);
   end Format_Voice_Header;

   procedure Format_Entry
     (Parent_Id : Natural;
      Item      : Gnaural_Entry;
      Buf       : out Entry_Buffer;
      Last      : out Entry_Length)
   is
   begin
      Buf  := [others => ' '];
      Last := 0;

      Append_Str (Buf, Last, "<entry parent=""");
      Append_Natural (Buf, Last, I64 (Parent_Id));
      Append_Str (Buf, Last, """ duration=""");
      Format_Scaled (I64 (Item.Duration_Ms), 1_000, Buf, Last);
      Append_Str (Buf, Last, """ volume_left=""");
      Format_Scaled (I64 (Item.Vol_Left_Bps), 10_000, Buf, Last);
      Append_Str (Buf, Last, """ volume_right=""");
      Format_Scaled (I64 (Item.Vol_Right_Bps), 10_000, Buf, Last);
      Append_Str (Buf, Last, """ beatfreq=""");
      Format_Scaled (Item.Beat_Freq_MHz, 1_000, Buf, Last);
      Append_Str (Buf, Last, """ basefreq=""");
      Format_Scaled (Item.Base_Freq_MHz, 1_000, Buf, Last);
      Append_Str (Buf, Last, """ state=""0""/>" & LF);
   end Format_Entry;

   function Upper_Ascii (Ch : Character) return Character is
     (if Ch >= 'a' and then Ch <= 'z' then
        Character'Val (Character'Pos (Ch) - 32)
      else Ch);

   function Is_Windows_Reserved_Stem (S : Bounded_Name) return Boolean is
      L : constant Name_Length := S.Len;
   begin
      if L = 3 then
         declare
            C1 : constant Character := Upper_Ascii (S.Data (1));
            C2 : constant Character := Upper_Ascii (S.Data (2));
            C3 : constant Character := Upper_Ascii (S.Data (3));
         begin
            return (C1 = 'C' and then C2 = 'O' and then C3 = 'N')
              or else (C1 = 'P' and then C2 = 'R' and then C3 = 'N')
              or else (C1 = 'A' and then C2 = 'U' and then C3 = 'X')
              or else (C1 = 'N' and then C2 = 'U' and then C3 = 'L');
         end;
      elsif L = 4 then
         declare
            C1 : constant Character := Upper_Ascii (S.Data (1));
            C2 : constant Character := Upper_Ascii (S.Data (2));
            C3 : constant Character := Upper_Ascii (S.Data (3));
            C4 : constant Character := S.Data (4);
         begin
            return C4 in '1' .. '9'
              and then ((C1 = 'C' and then C2 = 'O' and then C3 = 'M')
                        or else (C1 = 'L' and then C2 = 'P' and then C3 = 'T'));
         end;
      else
         return False;
      end if;
   end Is_Windows_Reserved_Stem;

   procedure Sanitize_Filename
     (Name : Bounded_Name;
      Dst  : out Bounded_Name)
   is
      Last_Was_Underscore : Boolean := True;
   begin
      Dst := (Data => [others => ' '], Len => 0);

      for I in 1 .. Name.Len loop
         pragma Loop_Invariant (Dst.Len <= Max_Safe_Stem);
         declare
            Ch : constant Character := Name.Data (I);
         begin
            if (Ch >= 'A' and then Ch <= 'Z')
              or else (Ch >= 'a' and then Ch <= 'z')
              or else (Ch >= '0' and then Ch <= '9')
              or else Ch = '-'
              or else Ch = '_'
            then
               if Dst.Len < Max_Safe_Stem then
                  Dst.Len := Dst.Len + 1;
                  Dst.Data (Dst.Len) := Ch;
                  Last_Was_Underscore := (Ch = '_');
               end if;
            elsif not Last_Was_Underscore then
               if Dst.Len < Max_Safe_Stem then
                  Dst.Len := Dst.Len + 1;
                  Dst.Data (Dst.Len) := '_';
                  Last_Was_Underscore := True;
               end if;
            end if;
         end;
      end loop;

      while Dst.Len > 0 and then Dst.Data (Dst.Len) = '_' loop
         pragma Loop_Invariant (Dst.Len <= Max_Safe_Stem);
         pragma Loop_Variant (Decreases => Dst.Len);
         Dst.Len := Dst.Len - 1;
      end loop;

      if Dst.Len = 0 then
         Dst.Data (1 .. 6) := "preset";
         Dst.Len           := 6;
      elsif Dst.Len in 3 .. 4 and then Is_Windows_Reserved_Stem (Dst) then
         declare
            Orig_Len : constant Name_Length := Dst.Len;
         begin
            for J in reverse 1 .. Orig_Len loop
               pragma Loop_Invariant (Orig_Len <= 4);
               Dst.Data (J + 7) := Dst.Data (J);
            end loop;
            Dst.Data (1 .. 7) := "preset_";
            Dst.Len           := Orig_Len + 7;
         end;
      end if;
   end Sanitize_Filename;

end Gnaural_Xml;
