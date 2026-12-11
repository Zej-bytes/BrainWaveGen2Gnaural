pragma SPARK_Mode (Off);

with Ada.Command_Line;
with Ada.Characters.Handling;
with Ada.Directories;
with Ada.Strings.Fixed;
with Ada.Text_IO;
with Ada.Unchecked_Deallocation;
with Interfaces;
with Bwg_File_IO;       use Bwg_File_IO;
with Bwg_Parser;        use Bwg_Parser;
with Bwg_Types;         use Bwg_Types;
with Bwg_Wav_Synth;     use Bwg_Wav_Synth;
with Gnaural_Converter; use Gnaural_Converter;
with Gnaural_Xml;       use Gnaural_Xml;

procedure Main is
   use Ada.Command_Line;
   use Ada.Text_IO;

   type Preset_Access   is access Bwg_Preset;
   type Schedule_Access is access Gnaural_Schedule;

   procedure Free_Preset is new Ada.Unchecked_Deallocation
     (Bwg_Preset, Preset_Access);
   procedure Free_Schedule is new Ada.Unchecked_Deallocation
     (Gnaural_Schedule, Schedule_Access);

   procedure Print_Usage is
   begin
      Put_Line ("bwg2gnaural - Convert BrainWave Generator (.bwg) files to Gnaural (.gnaural) or WAV audio (.wav)");
      Put_Line ("");
      Put_Line ("Usage:");
      Put_Line ("  bwg2gnaural <input.bwg> [output.gnaural | output.wav | output_dir] [options]");
      Put_Line ("");
      Put_Line ("Options:");
      Put_Line ("  --list             List all presets in the .bwg file without converting");
      Put_Line ("  --preset <N>       Convert only preset #N (1-based index from --list)");
      Put_Line ("  --all              Convert all presets into output directory");
      Put_Line ("  --wav              Export 16-bit 44.1 kHz stereo WAV audio (auto-enabled for .wav output)");
      Put_Line ("  --seconds <N>      Maximum WAV duration in seconds (0 = auto; caps continuous loops at 600s)");
      Put_Line ("  --no-normalize     Keep raw per-voice volumes (do not scale by voice count)");
      Put_Line ("  --help, -h         Show this help message");
   end Print_Usage;

   function Has_Wav_Extension (Path : String) return Boolean is
      Lower : constant String := Ada.Characters.Handling.To_Lower (Path);
   begin
      return Lower'Length >= 4
        and then Lower (Lower'Last - 3 .. Lower'Last) = ".wav";
   end Has_Wav_Extension;

   function Trim (S : String) return String is
   begin
      return Ada.Strings.Fixed.Trim (S, Ada.Strings.Both);
   end Trim;

   function Format_Duration (Ms : Duration_Ms_T) return String is
      use Interfaces;
      Total_Sec : constant I64 := I64 (Ms) / 1_000;
      Mins      : constant I64 := Total_Sec / 60;
      Secs      : constant I64 := Total_Sec mod 60;
      Sec_Str   : constant String := Trim (I64'Image (Secs));
   begin
      if Secs < 10 then
         return Trim (I64'Image (Mins)) & ":0" & Sec_Str;
      else
         return Trim (I64'Image (Mins)) & ":" & Sec_Str;
      end if;
   end Format_Duration;

   function Pad2 (N : Positive) return String is
      S : constant String := Trim (Positive'Image (N));
   begin
      if N < 10 then
         return "0" & S;
      else
         return S;
      end if;
   end Pad2;

   function Strip_Extension (Path : String) return String is
      Base : constant String := Ada.Directories.Simple_Name (Path);
      Dot  : Natural := 0;
   begin
      for I in reverse Base'Range loop
         if Base (I) = '.' then
            Dot := I;
            exit;
         end if;
      end loop;
      if Dot > Base'First then
         return Base (Base'First .. Dot - 1);
      else
         return Base;
      end if;
   end Strip_Extension;

   Input_Idx        : Natural := 0;
   Output_Idx       : Natural := 0;
   List_Only        : Boolean := False;
   Force_All        : Boolean := False;
   Export_Wav       : Boolean := False;
   Max_Wav_Seconds  : Natural := 0;
   Normalize_Volume : Boolean := True;
   Selected_Preset  : Natural := 0;
   Arg_I            : Positive := 1;

   Bytes            : Byte_Array_Access := null;
   Read_Ok          : Boolean := False;
   Header           : Bwg_Header;
   P_Status         : Parse_Status;
   Catalog          : Preset_Catalog;
   Preset_Ptr       : Preset_Access := null;
   Schedule_Ptr     : Schedule_Access := null;
   Next_Off         : Natural;
   C_Status         : Convert_Status;
   W_Plan           : Wav_Render_Plan;
   Write_Ok         : Boolean;
begin
   if Argument_Count = 0 then
      Print_Usage;
      Set_Exit_Status (Failure);
      return;
   end if;

   while Arg_I <= Argument_Count loop
      declare
         Arg : constant String := Argument (Arg_I);
      begin
         if Arg = "--help" or else Arg = "-h" then
            Print_Usage;
            return;
         elsif Arg = "--list" then
            List_Only := True;
         elsif Arg = "--all" then
            Force_All := True;
         elsif Arg = "--wav" then
            Export_Wav := True;
         elsif Arg = "--no-normalize" then
            Normalize_Volume := False;
         elsif Arg = "--seconds" then
            if Arg_I >= Argument_Count then
               Put_Line (Standard_Error, "Error: --seconds requires a non-negative integer.");
               Set_Exit_Status (Failure);
               return;
            end if;
            Arg_I := Arg_I + 1;
            begin
               Max_Wav_Seconds := Natural'Value (Argument (Arg_I));
            exception
               when others =>
                  Put_Line (Standard_Error, "Error: invalid seconds value '" & Argument (Arg_I) & "'.");
                  Set_Exit_Status (Failure);
                  return;
            end;
         elsif Arg = "--preset" then
            if Arg_I >= Argument_Count then
               Put_Line (Standard_Error, "Error: --preset requires a 1-based preset number.");
               Set_Exit_Status (Failure);
               return;
            end if;
            Arg_I := Arg_I + 1;
            begin
               Selected_Preset := Positive'Value (Argument (Arg_I));
            exception
               when others =>
                  Put_Line (Standard_Error, "Error: invalid preset number '" & Argument (Arg_I) & "'.");
                  Set_Exit_Status (Failure);
                  return;
            end;
         elsif Arg'Length > 0 and then Arg (Arg'First) = '-' then
            Put_Line (Standard_Error, "Error: unknown option '" & Arg & "'.");
            Set_Exit_Status (Failure);
            return;
         else
            if Input_Idx = 0 then
               Input_Idx := Arg_I;
            elsif Output_Idx = 0 then
               Output_Idx := Arg_I;
            else
               Put_Line (Standard_Error, "Error: unexpected extra argument '" & Arg & "'.");
               Set_Exit_Status (Failure);
               return;
            end if;
         end if;
      end;
      Arg_I := Arg_I + 1;
   end loop;

   if Input_Idx = 0 then
      Put_Line (Standard_Error, "Error: missing input .bwg file.");
      Print_Usage;
      Set_Exit_Status (Failure);
      return;
   end if;

   declare
      Input_Path : constant String := Argument (Input_Idx);
   begin
      Read_File_Bytes (Input_Path, Bytes, Read_Ok);
      if not Read_Ok or else Bytes = null then
         Put_Line (Standard_Error, "Error: could not read '" & Input_Path & "'.");
         Set_Exit_Status (Failure);
         return;
      end if;

      Parse_Header (Bytes.all, Header, P_Status);
      if P_Status /= Status_Ok then
         Put_Line (Standard_Error, "Error: invalid BWG header (" & Parse_Status'Image (P_Status) & ").");
         Free_Bytes (Bytes);
         Set_Exit_Status (Failure);
         return;
      end if;

      Scan_Presets (Bytes.all, Header, Catalog, P_Status);
      if P_Status /= Status_Ok then
         Put_Line (Standard_Error, "Error: failed to scan presets (" & Parse_Status'Image (P_Status) & ").");
         Free_Bytes (Bytes);
         Set_Exit_Status (Failure);
         return;
      end if;

      Preset_Ptr   := new Bwg_Preset;
      Schedule_Ptr := new Gnaural_Schedule;

      if List_Only then
         Put_Line ("File: " & Input_Path
                   & " (" & Bwg_Version'Image (Header.Version)
                   & (if Header.Crlf_Stripped then ", CRLF-stripped" else "")
                   & ", " & Trim (Natural'Image (Catalog.Count)) & " preset(s))");
         for I in 1 .. Catalog.Count loop
            Parse_Preset
              (Bytes.all, Header, Catalog.Items (I).Offset,
               Preset_Ptr.all, Next_Off, P_Status);
            if P_Status = Status_Ok then
               Put_Line ("  [" & Pad2 (I) & "] "
                         & Preset_Ptr.Name.Data (1 .. Preset_Ptr.Name.Len)
                         & "  (stages=" & Trim (Natural'Image (Preset_Ptr.Num_Stages))
                         & ", duration=" & Format_Duration (Preset_Duration_Ms (Preset_Ptr.all))
                         & ")");
            else
               Put_Line ("  [" & Pad2 (I) & "] <parse error: " & Parse_Status'Image (P_Status) & ">");
            end if;
         end loop;
         Free_Preset (Preset_Ptr);
         Free_Schedule (Schedule_Ptr);
         Free_Bytes (Bytes);
         return;
      end if;

      --  Single-preset conversion mode
      if Selected_Preset > 0 or else (Catalog.Count = 1 and then not Force_All) then
         declare
            Idx : constant Natural :=
              (if Selected_Preset > 0 then Selected_Preset else 1);
            Want_Wav : constant Boolean :=
              Export_Wav
              or else (Output_Idx > 0 and then Has_Wav_Extension (Argument (Output_Idx)));
            Out_Path : constant String :=
              (if Output_Idx > 0 then Argument (Output_Idx)
               elsif Want_Wav then Strip_Extension (Input_Path) & ".wav"
               else Strip_Extension (Input_Path) & ".gnaural");
         begin
            if Idx = 0 or else Idx > Catalog.Count then
               Put_Line (Standard_Error,
                         "Error: preset #" & Trim (Natural'Image (Idx))
                         & " out of range (1 .. " & Trim (Natural'Image (Catalog.Count)) & ").");
               Free_Preset (Preset_Ptr);
               Free_Schedule (Schedule_Ptr);
               Free_Bytes (Bytes);
               Set_Exit_Status (Failure);
               return;
            end if;

            Parse_Preset
              (Bytes.all, Header, Catalog.Items (Idx).Offset,
               Preset_Ptr.all, Next_Off, P_Status);
            if P_Status /= Status_Ok then
               Put_Line (Standard_Error, "Error parsing preset: " & Parse_Status'Image (P_Status));
               Free_Preset (Preset_Ptr);
               Free_Schedule (Schedule_Ptr);
               Free_Bytes (Bytes);
               Set_Exit_Status (Failure);
               return;
            end if;

            if Want_Wav then
               Write_Wav_File
                 (Out_Path, Preset_Ptr.all, Normalize_Volume, Max_Wav_Seconds, W_Plan, Write_Ok);
               if W_Plan.Status /= Wav_Ok then
                  Put_Line (Standard_Error, "Error preparing WAV: " & Wav_Status'Image (W_Plan.Status));
                  Free_Preset (Preset_Ptr);
                  Free_Schedule (Schedule_Ptr);
                  Free_Bytes (Bytes);
                  Set_Exit_Status (Failure);
                  return;
               end if;
               if not Write_Ok then
                  Put_Line (Standard_Error, "Error: failed to write '" & Out_Path & "'.");
                  Free_Preset (Preset_Ptr);
                  Free_Schedule (Schedule_Ptr);
                  Free_Bytes (Bytes);
                  Set_Exit_Status (Failure);
                  return;
               end if;

               declare
                  use Interfaces;
                  Rendered_Sec : constant Integer_64 :=
                    W_Plan.Total_Frames / I64 (Sample_Rate_Hz);
               begin
                  Put_Line ("Converted: " & Preset_Ptr.Name.Data (1 .. Preset_Ptr.Name.Len));
                  Put_Line ("  Output : " & Out_Path);
                  Put_Line ("  Format : 44100 Hz, 16-bit PCM Stereo, "
                            & Trim (Interfaces.Integer_64'Image (Rendered_Sec)) & " s ("
                            & Trim (Interfaces.Integer_64'Image (W_Plan.Total_Frames)) & " frames)"
                            & (if W_Plan.Was_Capped then
                                 ", capped from " & Trim (Natural'Image (W_Plan.Natural_Seconds)) & " s"
                               else ""));
               end;
            else
               Convert_Preset (Preset_Ptr.all, Normalize_Volume, Schedule_Ptr.all, C_Status);
               if C_Status /= Convert_Ok then
                  Put_Line (Standard_Error, "Error converting preset: " & Convert_Status'Image (C_Status));
                  Free_Preset (Preset_Ptr);
                  Free_Schedule (Schedule_Ptr);
                  Free_Bytes (Bytes);
                  Set_Exit_Status (Failure);
                  return;
               end if;

               Write_Gnaural_File (Out_Path, Schedule_Ptr.all, Write_Ok);
               if not Write_Ok then
                  Put_Line (Standard_Error, "Error: failed to write '" & Out_Path & "'.");
                  Free_Preset (Preset_Ptr);
                  Free_Schedule (Schedule_Ptr);
                  Free_Bytes (Bytes);
                  Set_Exit_Status (Failure);
                  return;
               end if;

               Put_Line ("Converted: " & Preset_Ptr.Name.Data (1 .. Preset_Ptr.Name.Len));
               Put_Line ("  Output : " & Out_Path);
               Put_Line ("  Voices : " & Trim (Natural'Image (Schedule_Ptr.Voice_Count))
                         & ", Entries: " & Trim (Natural'Image (Schedule_Ptr.Total_Entry_Count))
                         & ", Duration: " & Format_Duration (Schedule_Ptr.Total_Time_Ms)
                         & ", Loops: " & Trim (Positive'Image (Schedule_Ptr.Loops)));
            end if;
         end;
      else
         --  Multi-preset batch export to output directory
         declare
            Ext_Str : constant String := (if Export_Wav then "wav" else "gnaural");
            Out_Dir : constant String :=
              (if Output_Idx > 0 then Argument (Output_Idx)
               elsif Export_Wav then Strip_Extension (Input_Path) & "_wav"
               else Strip_Extension (Input_Path) & "_gnaural");
            Converted : Natural := 0;
            Safe_Stem : Bounded_Name;
         begin
            if not Ada.Directories.Exists (Out_Dir) then
               Ada.Directories.Create_Path (Out_Dir);
            end if;

            for I in 1 .. Catalog.Count loop
               Parse_Preset
                 (Bytes.all, Header, Catalog.Items (I).Offset,
                  Preset_Ptr.all, Next_Off, P_Status);
               if P_Status = Status_Ok then
                  Sanitize_Filename (Preset_Ptr.Name, Safe_Stem);
                  declare
                     File_Path : constant String :=
                       Ada.Directories.Compose
                         (Containing_Directory => Out_Dir,
                          Name => Pad2 (I) & "_" & Safe_Stem.Data (1 .. Safe_Stem.Len),
                          Extension => Ext_Str);
                  begin
                     if Export_Wav then
                        Write_Wav_File
                          (File_Path, Preset_Ptr.all, Normalize_Volume, Max_Wav_Seconds,
                           W_Plan, Write_Ok);
                        if W_Plan.Status = Wav_Ok and then Write_Ok then
                           Converted := Converted + 1;
                           Put_Line ("  [" & Pad2 (I) & "] -> " & File_Path);
                        elsif W_Plan.Status /= Wav_Ok then
                           Put_Line (Standard_Error,
                                     "  [" & Pad2 (I) & "] skipped (" & Wav_Status'Image (W_Plan.Status) & ")");
                        else
                           Put_Line (Standard_Error, "  [" & Pad2 (I) & "] write failed: " & File_Path);
                        end if;
                     else
                        Convert_Preset (Preset_Ptr.all, Normalize_Volume, Schedule_Ptr.all, C_Status);
                        if C_Status = Convert_Ok then
                           Write_Gnaural_File (File_Path, Schedule_Ptr.all, Write_Ok);
                           if Write_Ok then
                              Converted := Converted + 1;
                              Put_Line ("  [" & Pad2 (I) & "] -> " & File_Path);
                           else
                              Put_Line (Standard_Error, "  [" & Pad2 (I) & "] write failed: " & File_Path);
                           end if;
                        else
                           Put_Line (Standard_Error,
                                     "  [" & Pad2 (I) & "] skipped (" & Convert_Status'Image (C_Status) & ")");
                        end if;
                     end if;
                  end;
               else
                  Put_Line (Standard_Error,
                            "  [" & Pad2 (I) & "] parse error (" & Parse_Status'Image (P_Status) & ")");
               end if;
            end loop;

            Put_Line ("Converted " & Trim (Natural'Image (Converted))
                      & " / " & Trim (Natural'Image (Catalog.Count))
                      & " presets into " & Out_Dir);
         end;
      end if;

      Free_Preset (Preset_Ptr);
      Free_Schedule (Schedule_Ptr);
      Free_Bytes (Bytes);
   end;
end Main;
