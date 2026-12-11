pragma SPARK_Mode (On);

package body Gnaural_Xml is

   LF : constant Character := Character'Val (10);

   procedure Append_Char
     (Buf  : in out String;
      Last : in out Natural;
      Ch   : Character)
   with Pre  => Buf'First = 1 and then Last <= Buf'Last,
        Post => Last <= Buf'Last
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
   with Pre  => Buf'First = 1 and then Last <= Buf'Last,
        Post => Last <= Buf'Last
   is
   begin
      for I in S'Range loop
         pragma Loop_Invariant (Last <= Buf'Last);
         Append_Char (Buf, Last, S (I));
      end loop;
   end Append_Str;

   procedure Append_Natural
     (Buf  : in out String;
      Last : in out Natural;
      Val  : I64)
   with Pre  => Buf'First = 1
                and then Last <= Buf'Last
                and then Val >= 0,
        Post => Last <= Buf'Last
   is
      Digits_Buf : String (1 .. 24) := [others => '0'];
      Len        : Natural := 0;
      Cur        : I64 := Val;
   begin
      if Cur = 0 then
         Append_Char (Buf, Last, '0');
         return;
      end if;

      while Cur > 0 and then Len < 24 loop
         pragma Loop_Invariant (Cur >= 0);
         pragma Loop_Invariant (Len < 24);
         declare
            D : constant Natural := Natural (Cur mod 10);
         begin
            Len := Len + 1;
            Digits_Buf (Len) := Character'Val (Character'Pos ('0') + D);
            Cur := Cur / 10;
         end;
      end loop;

      for I in reverse 1 .. Len loop
         pragma Loop_Invariant (Last <= Buf'Last);
         Append_Char (Buf, Last, Digits_Buf (I));
      end loop;
   end Append_Natural;

   procedure Append_Xml_Escaped
     (Buf  : in out String;
      Last : in out Natural;
      S    : String)
   with Pre  => Buf'First = 1 and then Last <= Buf'Last,
        Post => Last <= Buf'Last
   is
   begin
      for I in S'Range loop
         pragma Loop_Invariant (Last <= Buf'Last);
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
                  --  Emit printable ASCII, tab, and LF; replace CR and high/control bytes cleanly
                  if (Pos >= 32 and then Pos <= 126) or else Pos = 9 or else Pos = 10 then
                     Append_Char (Buf, Last, Ch);
                  elsif Pos = 13 then
                     null;  --  normalize CRLF to LF
                  elsif Pos >= 160 then
                     --  Encode Latin-1 characters as XML numeric character reference &#NNN;
                     Append_Str (Buf, Last, "&#");
                     Append_Natural (Buf, Last, I64 (Pos));
                     Append_Char (Buf, Last, ';');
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
            Trim_End := Trim_End - 1;
         end loop;

         if Trim_End > 0 then
            Append_Char (Buf, Last, '.');
            for I in 1 .. Trim_End loop
               pragma Loop_Invariant (Last <= Buf'Last);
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
      Buf       : out Xml_Buffer;
      Last      : out Xml_Length)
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

   procedure Sanitize_Filename
     (Name : Bounded_Name;
      Dst  : out Bounded_Name)
   is
      Last_Was_Underscore : Boolean := True;
   begin
      Dst := (Data => [others => ' '], Len => 0);

      for I in 1 .. Name.Len loop
         pragma Loop_Invariant (Dst.Len <= Max_Name_Len);
         declare
            Ch : constant Character := Name.Data (I);
         begin
            if (Ch >= 'A' and then Ch <= 'Z')
              or else (Ch >= 'a' and then Ch <= 'z')
              or else (Ch >= '0' and then Ch <= '9')
              or else Ch = '-'
              or else Ch = '_'
            then
               if Dst.Len < Max_Name_Len then
                  Dst.Len := Dst.Len + 1;
                  Dst.Data (Dst.Len) := Ch;
                  Last_Was_Underscore := (Ch = '_');
               end if;
            elsif not Last_Was_Underscore then
               if Dst.Len < Max_Name_Len then
                  Dst.Len := Dst.Len + 1;
                  Dst.Data (Dst.Len) := '_';
                  Last_Was_Underscore := True;
               end if;
            end if;
         end;
      end loop;

      while Dst.Len > 0 and then Dst.Data (Dst.Len) = '_' loop
         Dst.Len := Dst.Len - 1;
      end loop;

      if Dst.Len = 0 then
         Dst.Data (1 .. 6) := "preset";
         Dst.Len           := 6;
      end if;
   end Sanitize_Filename;

end Gnaural_Xml;
