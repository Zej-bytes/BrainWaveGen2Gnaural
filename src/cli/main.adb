pragma SPARK_Mode (Off);

with Ada.Command_Line;
with Ada.Directories;
with Ada.Exceptions;
with Ada.Strings.Unbounded; use Ada.Strings.Unbounded;
with Ada.Text_IO;
with Ada.Unchecked_Deallocation;
with Bwg_App_Common;    use Bwg_App_Common;
with Bwg_Batch_Pool;    use Bwg_Batch_Pool;
with Bwg_File_IO;       use Bwg_File_IO;
with Bwg_Parser;        use Bwg_Parser;
with Bwg_Types;         use Bwg_Types;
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
      Put_Line ("  --jobs <N>         Worker thread count for batch export (0 = auto; max 64)");
      Put_Line ("  --no-normalize     Keep raw per-voice volumes (do not scale by voice count)");
      Put_Line ("  --help, -h         Show this help message");
   end Print_Usage;

   Input_Idx        : Natural  := 0;
   Output_Idx       : Natural  := 0;
   List_Only        : Boolean  := False;
   Force_All        : Boolean  := False;
   Export_Wav       : Boolean  := False;
   Max_Wav_Seconds  : Natural  := 0;
   Max_Jobs         : Natural  := 0;
   Normalize_Volume : Boolean  := True;
   Selected_Preset  : Natural  := 0;
   Arg_I            : Positive := 1;

   Bytes            : Byte_Array_Access := null;
   Preset_Ptr       : Preset_Access     := null;
   Schedule_Ptr     : Schedule_Access   := null;
   Read_Ok          : Boolean           := False;
   Header           : Bwg_Header;
   P_Status         : Parse_Status;
   Catalog          : Preset_Catalog;

   procedure Cleanup is
   begin
      Free_Preset (Preset_Ptr);
      Free_Schedule (Schedule_Ptr);
      Free_Bytes (Bytes);
   end Cleanup;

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
         elsif Arg = "--jobs" then
            if Arg_I >= Argument_Count then
               Put_Line (Standard_Error, "Error: --jobs requires a non-negative integer.");
               Set_Exit_Status (Failure);
               return;
            end if;
            Arg_I := Arg_I + 1;
            begin
               Max_Jobs := Natural'Value (Argument (Arg_I));
            exception
               when others =>
                  Put_Line (Standard_Error, "Error: invalid jobs value '" & Argument (Arg_I) & "'.");
                  Set_Exit_Status (Failure);
                  return;
            end;
            if Max_Jobs > Max_Worker_Pool_Size then
               Put_Line (Standard_Error,
                         "Error: --jobs exceeds maximum allowed worker count ("
                         & Trim (Natural'Image (Max_Worker_Pool_Size)) & ").");
               Set_Exit_Status (Failure);
               return;
            end if;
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
         elsif Input_Idx = 0 then
            Input_Idx := Arg_I;
         elsif Output_Idx = 0 then
            Output_Idx := Arg_I;
         else
            Put_Line (Standard_Error, "Error: unexpected extra argument '" & Arg & "'.");
            Set_Exit_Status (Failure);
            return;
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
         Cleanup;
         Set_Exit_Status (Failure);
         return;
      end if;

      Scan_Presets (Bytes.all, Header, Catalog, P_Status);
      if P_Status /= Status_Ok then
         Put_Line (Standard_Error, "Error: failed to scan presets (" & Parse_Status'Image (P_Status) & ").");
         Cleanup;
         Set_Exit_Status (Failure);
         return;
      end if;

      if Catalog.Truncated then
         Put_Line (Standard_Error,
                   "Warning: preset bank exceeded catalog limit ("
                   & Trim (Natural'Image (Max_Catalog_Presets))
                   & "); additional presets were skipped.");
      end if;

      Preset_Ptr   := new Bwg_Preset;
      Schedule_Ptr := new Gnaural_Schedule;

      if List_Only then
         Put_Line ("File: " & Input_Path
                   & " (" & Bwg_Version'Image (Header.Version)
                   & (if Header.Crlf_Stripped then ", CRLF-stripped" else "")
                   & ", " & Trim (Natural'Image (Catalog.Count)) & " preset(s))");
         for I in 1 .. Catalog.Count loop
            declare
               Unused_Next_Off : Natural;
            begin
               Parse_Preset
                 (Bytes.all, Header, Catalog.Items (I).Offset,
                  Preset_Ptr.all, Unused_Next_Off, P_Status);
               pragma Unreferenced (Unused_Next_Off);
            end;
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
         Cleanup;
         return;
      end if;

      --  Single-preset conversion mode
      if Selected_Preset > 0 or else (Catalog.Count = 1 and then not Force_All) then
         declare
            Idx      : constant Natural :=
              (if Selected_Preset > 0 then Selected_Preset else 1);
            Want_Wav : constant Boolean :=
              Export_Wav
              or else (Output_Idx > 0 and then Has_Wav_Extension (Argument (Output_Idx)));
            Fmt      : constant Export_Format :=
              (if Want_Wav then Fmt_Wav else Fmt_Gnaural);
            Out_Path : constant String :=
              (if Output_Idx > 0 then Argument (Output_Idx)
               elsif Want_Wav then Strip_Extension (Input_Path) & ".wav"
               else Strip_Extension (Input_Path) & ".gnaural");
            Res      : Convert_Result;
         begin
            if Idx = 0 or else Idx > Catalog.Count then
               Put_Line (Standard_Error,
                         "Error: preset #" & Trim (Natural'Image (Idx))
                         & " out of range (1 .. " & Trim (Natural'Image (Catalog.Count)) & ").");
               Cleanup;
               Set_Exit_Status (Failure);
               return;
            end if;

            declare
               Unused_Next_Off : Natural;
            begin
               Parse_Preset
                 (Bytes.all, Header, Catalog.Items (Idx).Offset,
                  Preset_Ptr.all, Unused_Next_Off, P_Status);
               pragma Unreferenced (Unused_Next_Off);
            end;
            if P_Status /= Status_Ok then
               Put_Line (Standard_Error, "Error parsing preset: " & Parse_Status'Image (P_Status));
               Cleanup;
               Set_Exit_Status (Failure);
               return;
            end if;

            Convert_Preset_To_File
              (Preset      => Preset_Ptr.all,
               Schedule    => Schedule_Ptr.all,
               Out_Path    => Out_Path,
               Fmt         => Fmt,
               Normalize   => Normalize_Volume,
               Max_Seconds => Max_Wav_Seconds,
               Result      => Res);

            if not Res.Ok then
               Put_Line (Standard_Error, "Error: " & To_String (Res.Err_Text) & " ('" & Out_Path & "').");
               Cleanup;
               Set_Exit_Status (Failure);
               return;
            end if;

            Put_Line ("Converted: " & Preset_Ptr.Name.Data (1 .. Preset_Ptr.Name.Len));
            Put_Line ("  Output : " & Out_Path);
            Put_Line ("  Detail : " & To_String (Res.Detail));
            if Res.Has_Unrendered_Bg then
               Put_Line (Standard_Error,
                         "Warning: preset references an external background WAV file that is omitted in direct WAV synthesis.");
            end if;
         end;
      else
         --  Multi-preset parallel batch export to output directory
         declare
            Ext_Str   : constant String := (if Export_Wav then "wav" else "gnaural");
            Fmt       : constant Export_Format :=
              (if Export_Wav then Fmt_Wav else Fmt_Gnaural);
            Out_Dir   : constant String :=
              (if Output_Idx > 0 then Argument (Output_Idx)
               elsif Export_Wav then Strip_Extension (Input_Path) & "_wav"
               else Strip_Extension (Input_Path) & "_gnaural");
            Jobs      : Job_Vectors.Vector;
            Safe_Stem : Bounded_Name;
            Run       : Batch_Run_Access;
            Final     : Batch_Snapshot;
         begin
            begin
               if not Ada.Directories.Exists (Out_Dir) then
                  Ada.Directories.Create_Path (Out_Dir);
               end if;
            exception
               when E : others =>
                  Put_Line (Standard_Error,
                            "Error: could not create output directory '" & Out_Dir
                            & "': " & Ada.Exceptions.Exception_Message (E));
                  Cleanup;
                  Set_Exit_Status (Failure);
                  return;
            end;

            for I in 1 .. Catalog.Count loop
               Sanitize_Filename (Catalog.Items (I).Name, Safe_Stem);
               declare
                  File_Path : constant String :=
                    Ada.Directories.Compose
                      (Containing_Directory => Out_Dir,
                       Name      => Pad2 (I) & "_" & Safe_Stem.Data (1 .. Safe_Stem.Len),
                       Extension => Ext_Str);
               begin
                  Jobs.Append
                    (Batch_Job'
                       (Bytes         => Bytes,
                        Header        => Header,
                        Preset_Offset => Catalog.Items (I).Offset,
                        Out_Path      => To_Unbounded_String (File_Path),
                        Out_Dir       => To_Unbounded_String (Out_Dir),
                        Fmt           => Fmt,
                        Normalize     => Normalize_Volume,
                        Max_Seconds   => Max_Wav_Seconds));
               end;
            end loop;

            Run := Start_Batch (Jobs => Jobs, Listener => null, Max_Workers => Max_Jobs);
            Wait_And_Destroy (Run, Final);

            Put_Line ("Converted " & Trim (Natural'Image (Final.Succeeded))
                      & " / " & Trim (Natural'Image (Final.Total))
                      & " presets into " & Out_Dir);
            if Final.Failed > 0 then
               Put_Line (Standard_Error,
                         "Warning: " & Trim (Natural'Image (Final.Failed))
                         & " preset(s) failed (last error: " & To_String (Final.Last_Error) & ").");
            end if;
            if Final.Has_Bg_Warning then
               Put_Line (Standard_Error,
                         "Warning: one or more presets reference external background WAV files omitted in direct WAV synthesis.");
            end if;
            if Final.Succeeded = 0 and then Final.Total > 0 then
               Cleanup;
               Set_Exit_Status (Failure);
               return;
            end if;
         end;
      end if;

      Cleanup;
   end;
exception
   when E : others =>
      Put_Line (Standard_Error, "Fatal error: " & Ada.Exceptions.Exception_Message (E));
      Cleanup;
      Set_Exit_Status (Failure);
end Main;
