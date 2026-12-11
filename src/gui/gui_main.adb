pragma SPARK_Mode (Off);

with Ada.Containers.Vectors;
with Ada.Directories;
with Ada.Exceptions;
with Ada.Strings.Unbounded; use Ada.Strings.Unbounded;
with Ada.Unchecked_Deallocation;
with Interfaces;            use Interfaces;
with Interfaces.C;          use Interfaces.C;
with System;
with Bwg_App_Common;        use Bwg_App_Common;
with Bwg_Batch_Pool;        use Bwg_Batch_Pool;
with Bwg_File_IO;           use Bwg_File_IO;
with Bwg_Parser;            use Bwg_Parser;
with Bwg_Types;             use Bwg_Types;
with Bwg_Wav_Synth;         use Bwg_Wav_Synth;
with Gnaural_Converter;     use Gnaural_Converter;
with Gnaural_Xml;           use Gnaural_Xml;
with Win32_Unicode_Api;     use Win32_Unicode_Api;

procedure Gui_Main is
   use type System.Address;

   --  Control IDs
   ID_EDIT_INPUT     : constant := 101;
   ID_BTN_BROWSE     : constant := 102;
   ID_BTN_CLEAR      : constant := 110;
   ID_LIST_PRESETS   : constant := 103;
   ID_EDIT_DESC      : constant := 104;
   ID_CHK_NORM       : constant := 105;
   ID_EDIT_WAV_MIN   : constant := 112;
   ID_BTN_CONV_ONE   : constant := 106;
   ID_BTN_CONV_ALL   : constant := 107;
   ID_BTN_CONV_HERE  : constant := 111;
   ID_BTN_WAV_ONE    : constant := 113;
   ID_BTN_WAV_ALL    : constant := 114;
   ID_BTN_WAV_HERE   : constant := 115;
   ID_BTN_OPEN_GNA   : constant := 108;
   ID_BTN_CANCEL     : constant := 116;
   ID_LBL_STATUS     : constant := 109;

   type Preset_Access is access Bwg_Preset;
   procedure Free_Preset is new Ada.Unchecked_Deallocation (Bwg_Preset, Preset_Access);

   type Wchar_Buf_Access is access Wchar_Buffer;
   procedure Free_Wchars is new Ada.Unchecked_Deallocation (Wchar_Buffer, Wchar_Buf_Access);

   type Loaded_File is record
      Path    : Unbounded_String;
      Bytes   : Byte_Array_Access := null;
      Header  : Bwg_Header;
      Catalog : Preset_Catalog;
   end record;

   package File_Vectors is new Ada.Containers.Vectors
     (Index_Type => Positive, Element_Type => Loaded_File);

   type Preset_Ref is record
      File_Idx   : Positive := 1;
      Preset_Idx : Positive := 1;
   end record;

   package Preset_Ref_Vectors is new Ada.Containers.Vectors
     (Index_Type => Positive, Element_Type => Preset_Ref);

   G_Inst           : HINSTANCE := Null_Handle;
   G_Font           : HFONT     := Null_Handle;
   G_Main_Hwnd      : HWND_T    := Null_Handle;
   G_Edit_Input     : HWND_T    := Null_Handle;
   G_Btn_Browse     : HWND_T    := Null_Handle;
   G_Btn_Clear      : HWND_T    := Null_Handle;
   G_List_Presets   : HWND_T    := Null_Handle;
   G_Edit_Desc      : HWND_T    := Null_Handle;
   G_Chk_Norm       : HWND_T    := Null_Handle;
   G_Edit_Wav_Min   : HWND_T    := Null_Handle;
   G_Btn_Conv_One   : HWND_T    := Null_Handle;
   G_Btn_Conv_Here  : HWND_T    := Null_Handle;
   G_Btn_Conv_All   : HWND_T    := Null_Handle;
   G_Btn_Wav_One    : HWND_T    := Null_Handle;
   G_Btn_Wav_Here   : HWND_T    := Null_Handle;
   G_Btn_Wav_All    : HWND_T    := Null_Handle;
   G_Btn_Open_Gna   : HWND_T    := Null_Handle;
   G_Btn_Cancel     : HWND_T    := Null_Handle;
   G_Lbl_Status     : HWND_T    := Null_Handle;

   G_Files          : File_Vectors.Vector;
   G_Presets        : Preset_Ref_Vectors.Vector;
   G_Preset_Ptr     : Preset_Access    := null;
   G_Last_Output    : Unbounded_String := Null_Unbounded_String;

   --  Background batch state & coalesced Win32 UI mailbox
   G_Mailbox        : UI_Progress_Mailbox;
   G_Active_Batch   : Batch_Run_Access := null;
   G_Batch_Label    : Unbounded_String := Null_Unbounded_String;
   G_Batch_Dest     : Unbounded_String := Null_Unbounded_String;
   G_Batch_Is_Single : Boolean         := False;

   type Gui_Batch_Listener is new Batch_Listener with null record;

   overriding procedure On_Batch_Event
     (Self  : in out Gui_Batch_Listener;
      Event : Batch_Snapshot);

   overriding procedure On_Batch_Event
     (Self  : in out Gui_Batch_Listener;
      Event : Batch_Snapshot)
   is
      pragma Unreferenced (Self);
   begin
      Enqueue_And_Alert (G_Mailbox, G_Main_Hwnd, Event);
   end On_Batch_Event;

   G_Listener : aliased Gui_Batch_Listener;

   procedure Set_Status (Text : String) is
   begin
      if G_Lbl_Status /= Null_Handle then
         Set_Text_Utf8 (G_Lbl_Status, Text);
      end if;
   end Set_Status;

   function To_CRLF (S : String) return String is
      Max_Out : constant Natural := S'Length * 2;
      Out_Buf : String (1 .. Max_Out);
      Pos     : Natural := 0;
   begin
      for I in S'Range loop
         if S (I) = Character'Val (10)
           and then (I = S'First or else S (I - 1) /= Character'Val (13))
         then
            Pos := Pos + 1;
            Out_Buf (Pos) := Character'Val (13);
            Pos := Pos + 1;
            Out_Buf (Pos) := Character'Val (10);
         elsif S (I) = Character'Val (13)
           or else S (I) = Character'Val (10)
           or else Character'Pos (S (I)) >= 32
         then
            Pos := Pos + 1;
            Out_Buf (Pos) := S (I);
         end if;
      end loop;
      return Out_Buf (1 .. Pos);
   end To_CRLF;

   function Has_Loaded_Path (Path : String) return Boolean is
   begin
      for F of G_Files loop
         if Paths_Equal_Windows (To_String (F.Path), Path) then
            return True;
         end if;
      end loop;
      return False;
   end Has_Loaded_Path;

   function Is_Busy return Boolean is (G_Active_Batch /= null);

   procedure Refresh_Controls_State is
      Busy        : constant Boolean := Is_Busy;
      Has_Presets : constant Boolean := not G_Presets.Is_Empty;
      Can_Export  : constant Boolean := Has_Presets and then not Busy;
      Num_Files   : constant Natural := Natural (G_Files.Length);
      Num_Presets : constant Natural := Natural (G_Presets.Length);
      Dummy_B     : BOOL;
      pragma Unreferenced (Dummy_B);
   begin
      Dummy_B := EnableWindow (G_Btn_Browse, (if Busy then 0 else 1));
      Dummy_B := EnableWindow (G_Btn_Clear, (if Num_Files > 0 and then not Busy then 1 else 0));
      Dummy_B := EnableWindow (G_Btn_Conv_Here, (if Can_Export then 1 else 0));
      Dummy_B := EnableWindow (G_Btn_Conv_One, (if Can_Export then 1 else 0));
      Dummy_B := EnableWindow (G_Btn_Conv_All, (if Can_Export then 1 else 0));
      Dummy_B := EnableWindow (G_Btn_Wav_Here, (if Can_Export then 1 else 0));
      Dummy_B := EnableWindow (G_Btn_Wav_One, (if Can_Export then 1 else 0));
      Dummy_B := EnableWindow (G_Btn_Wav_All, (if Can_Export then 1 else 0));
      Dummy_B := EnableWindow (G_Btn_Cancel, (if Busy then 1 else 0));
      Dummy_B := EnableWindow
        (G_Btn_Open_Gna, (if Length (G_Last_Output) > 0 and then not Busy then 1 else 0));

      if Num_Files = 0 then
         Set_Text_Utf8 (G_Edit_Input, "");
      elsif Num_Files = 1 then
         Set_Text_Utf8 (G_Edit_Input, To_String (G_Files (1).Path));
      else
         Set_Text_Utf8
           (G_Edit_Input,
            Trim (Natural'Image (Num_Files)) & " BWG files loaded ("
            & Trim (Natural'Image (Num_Presets)) & " presets total)");
      end if;
   end Refresh_Controls_State;

   procedure Update_Selected_Preset_Details is
      Sel      : LRESULT;
      Ref      : Preset_Ref;
      Next_Off : Natural;
      P_Status : Parse_Status;
      CRLF     : constant String := Character'Val (13) & Character'Val (10);
   begin
      if G_Presets.Is_Empty then
         Set_Text_Utf8 (G_Edit_Desc, "");
         return;
      end if;

      Sel := SendMessageW (G_List_Presets, LB_GETCURSEL, 0, 0);
      if Sel < 0 or else Natural (Sel) >= Natural (G_Presets.Length) then
         Set_Text_Utf8 (G_Edit_Desc, "");
         return;
      end if;

      Ref := G_Presets (Positive (Sel + 1));
      declare
         LF_Rec : Loaded_File renames G_Files (Ref.File_Idx);
      begin
         if LF_Rec.Bytes = null then
            Set_Text_Utf8 (G_Edit_Desc, "");
            return;
         end if;

         Parse_Preset
           (LF_Rec.Bytes.all, LF_Rec.Header,
            LF_Rec.Catalog.Items (Ref.Preset_Idx).Offset,
            G_Preset_Ptr.all, Next_Off, P_Status);

         if P_Status /= Status_Ok then
            Set_Text_Utf8 (G_Edit_Desc, "Parse error: " & Parse_Status'Image (P_Status));
            return;
         end if;

         declare
            Max_V : Natural := 0;
            Desc  : constant String :=
              G_Preset_Ptr.Description.Data (1 .. G_Preset_Ptr.Description.Len);
         begin
            for S in 1 .. G_Preset_Ptr.Num_Stages loop
               if G_Preset_Ptr.Stages (S).Num_Voices > Max_V then
                  Max_V := G_Preset_Ptr.Stages (S).Num_Voices;
               end if;
            end loop;

            declare
               Info : constant String :=
                 "Preset: " & G_Preset_Ptr.Name.Data (1 .. G_Preset_Ptr.Name.Len) & CRLF
                 & "Source: " & To_String (LF_Rec.Path) & CRLF
                 & "Stages: " & Trim (Natural'Image (G_Preset_Ptr.Num_Stages))
                 & "   |   Tone Voices: " & Trim (Natural'Image (Max_V))
                 & "   |   Duration: " & Format_Duration (Preset_Duration_Ms (G_Preset_Ptr.all))
                 & CRLF & CRLF
                 & (if Desc'Length > 0 then To_CRLF (Desc) else "(No description)");
            begin
               Set_Text_Utf8 (G_Edit_Desc, Info);
            end;
         end;
      end;
   end Update_Selected_Preset_Details;

   procedure Free_All_Loaded_Files is
   begin
      for I in 1 .. Natural (G_Files.Length) loop
         declare
            Ptr : Byte_Array_Access := G_Files (I).Bytes;
         begin
            G_Files (I).Bytes := null;
            Free_Bytes (Ptr);
         end;
      end loop;
      G_Files.Clear;
      G_Presets.Clear;
   end Free_All_Loaded_Files;

   procedure Clear_All_Files is
      Dummy_L : LRESULT;
      pragma Unreferenced (Dummy_L);
   begin
      if Is_Busy then
         return;
      end if;
      Free_All_Loaded_Files;
      Dummy_L := SendMessageW (G_List_Presets, LB_RESETCONTENT, 0, 0);
      Set_Text_Utf8 (G_Edit_Desc, "");
      Refresh_Controls_State;
      Set_Status ("Cleared. Select or drop .bwg file(s) or a folder to begin.");
   end Clear_All_Files;

   procedure Add_Single_Bwg_File
     (Path          : String;
      Added_Files   : in out Natural;
      Added_Presets : in out Natural;
      Failed_Files  : in out Natural;
      Skipped_Dups  : in out Natural)
   is
      Raw_Bytes : Byte_Array_Access := null;
      Read_Ok   : Boolean := False;
      Hdr       : Bwg_Header;
      Cat       : Preset_Catalog;
      P_Status  : Parse_Status;
      Next_Off  : Natural;
      File_Idx  : Positive;
      Simple    : constant String := Ada.Directories.Simple_Name (Path);
      Dummy_L   : LRESULT;
      pragma Unreferenced (Dummy_L);
   begin
      if Has_Loaded_Path (Path) then
         Skipped_Dups := Skipped_Dups + 1;
         return;
      end if;

      Read_File_Bytes (Path, Raw_Bytes, Read_Ok);
      if not Read_Ok or else Raw_Bytes = null then
         Failed_Files := Failed_Files + 1;
         return;
      end if;

      Parse_Header (Raw_Bytes.all, Hdr, P_Status);
      if P_Status /= Status_Ok then
         Free_Bytes (Raw_Bytes);
         Failed_Files := Failed_Files + 1;
         return;
      end if;

      Scan_Presets (Raw_Bytes.all, Hdr, Cat, P_Status);
      if P_Status /= Status_Ok then
         Free_Bytes (Raw_Bytes);
         Failed_Files := Failed_Files + 1;
         return;
      end if;

      G_Files.Append
        (Loaded_File'
           (Path    => To_Unbounded_String (Path),
            Bytes   => Raw_Bytes,
            Header  => Hdr,
            Catalog => Cat));
      File_Idx    := Natural (G_Files.Length);
      Added_Files := Added_Files + 1;

      for I in 1 .. Cat.Count loop
         Parse_Preset
           (Raw_Bytes.all, Hdr, Cat.Items (I).Offset,
            G_Preset_Ptr.all, Next_Off, P_Status);

         G_Presets.Append (Preset_Ref'(File_Idx => File_Idx, Preset_Idx => I));
         Added_Presets := Added_Presets + 1;

         declare
            Global_Num : constant Positive := Natural (G_Presets.Length);
            Label_Str  : constant String :=
              (if P_Status = Status_Ok then
                 "[" & Pad2 (Global_Num) & "] "
                 & G_Preset_Ptr.Name.Data (1 .. G_Preset_Ptr.Name.Len)
                 & "  (" & Format_Duration (Preset_Duration_Ms (G_Preset_Ptr.all))
                 & ")  -  " & Simple
               else
                 "[" & Pad2 (Global_Num) & "] "
                 & Cat.Items (I).Name.Data (1 .. Cat.Items (I).Name.Len)
                 & "  -  " & Simple);
         begin
            Dummy_L := Add_Listbox_Utf8 (G_List_Presets, Label_Str);
         end;
      end loop;
   end Add_Single_Bwg_File;

   procedure Add_Path_Or_Directory
     (Path          : String;
      Added_Files   : in out Natural;
      Added_Presets : in out Natural;
      Failed_Files  : in out Natural;
      Skipped_Dups  : in out Natural)
   is
      use Ada.Directories;
   begin
      if not Exists (Path) then
         Failed_Files := Failed_Files + 1;
         return;
      end if;

      if Kind (Path) = Directory then
         declare
            Search   : Search_Type;
            Item     : Directory_Entry_Type;
            Started  : Boolean := False;
         begin
            Start_Search (Search, Path, "", [Ordinary_File => True, others => False]);
            Started := True;
            while More_Entries (Search) loop
               Get_Next_Entry (Search, Item);
               declare
                  Full      : constant String := Full_Name (Item);
                  F_Ignored : Natural := 0;
               begin
                  Add_Single_Bwg_File
                    (Full, Added_Files, Added_Presets, F_Ignored, Skipped_Dups);
               end;
            end loop;
            End_Search (Search);
         exception
            when others =>
               if Started then
                  End_Search (Search);
               end if;
               Failed_Files := Failed_Files + 1;
         end;
      else
         Add_Single_Bwg_File
           (Path, Added_Files, Added_Presets, Failed_Files, Skipped_Dups);
      end if;
   end Add_Path_Or_Directory;

   procedure Finalize_Add_Batch
     (Added_Files   : Natural;
      Added_Presets : Natural;
      Failed_Files  : Natural;
      Skipped_Dups  : Natural)
   is
      Sel     : LRESULT;
      Dummy_L : LRESULT;
      pragma Unreferenced (Dummy_L);
   begin
      Refresh_Controls_State;

      if not G_Presets.Is_Empty then
         Sel := SendMessageW (G_List_Presets, LB_GETCURSEL, 0, 0);
         if Sel < 0 then
            Dummy_L := SendMessageW (G_List_Presets, LB_SETCURSEL, 0, 0);
         end if;
         Update_Selected_Preset_Details;
      end if;

      if Added_Files > 0 then
         Set_Status
           ("Added " & Trim (Natural'Image (Added_Files)) & " file(s) ("
            & Trim (Natural'Image (Added_Presets)) & " preset(s)). Total: "
            & Trim (Natural'Image (Natural (G_Files.Length))) & " file(s), "
            & Trim (Natural'Image (Natural (G_Presets.Length))) & " preset(s)"
            & (if Failed_Files > 0 then
                 " [" & Trim (Natural'Image (Failed_Files)) & " invalid skipped]"
               else "")
            & (if Skipped_Dups > 0 then
                 " [" & Trim (Natural'Image (Skipped_Dups)) & " duplicate skipped]"
               else "")
            & ".");
      elsif Skipped_Dups > 0 and then Failed_Files = 0 then
         Set_Status ("Already loaded (" & Trim (Natural'Image (Skipped_Dups)) & " duplicate file(s) skipped).");
      elsif Failed_Files > 0 then
         Set_Status ("Could not load " & Trim (Natural'Image (Failed_Files)) & " file(s) (not valid BWG format).");
         Show_Message_Utf8
           (G_Main_Hwnd,
            "None of the selected files were valid BrainWave Generator (.bwg) files.",
            "BWG to Gnaural",
            MB_OK or MB_ICONERROR);
      else
         Set_Status ("No valid .bwg files found.");
      end if;
   end Finalize_Add_Batch;

   function Is_Normalize_Checked return Boolean is
      Res : constant LRESULT := SendMessageW (G_Chk_Norm, BM_GETCHECK, 0, 0);
   begin
      return Res = LRESULT (BST_CHECKED);
   end Is_Normalize_Checked;

   function Get_Wav_Max_Seconds return Natural is
      Buf  : aliased Wchar_Buffer (0 .. 31) := [others => wide_nul];
      Len  : constant Interfaces.C.int := GetWindowTextW (G_Edit_Wav_Min, Buf (0)'Address, 32);
      Mins : Natural;
   begin
      if Len <= 0 then
         return 0;
      end if;
      declare
         Txt : constant String := Trim (Wide_To_Utf8 (Buf));
      begin
         if Txt'Length = 0 then
            return 0;
         end if;
         Mins := Natural'Value (Txt);
         if Mins > 180 then
            return 10_800;
         end if;
         return Mins * 60;
      exception
         when others =>
            return Default_Loop_Cap_Seconds;
      end;
   end Get_Wav_Max_Seconds;

   procedure Remember_Output (Path : String) is
      Dummy_B : BOOL;
      pragma Unreferenced (Dummy_B);
   begin
      G_Last_Output := To_Unbounded_String (Path);
      if not Is_Busy then
         Dummy_B := EnableWindow (G_Btn_Open_Gna, 1);
      end if;
   end Remember_Output;

   procedure Launch_Background_Batch
     (Jobs      : Job_Vectors.Vector;
      Label     : String;
      Dest_Desc : String;
      Is_Single : Boolean)
   is
   begin
      if Is_Busy or else Jobs.Is_Empty then
         return;
      end if;

      G_Mailbox.Reset;
      G_Batch_Label     := To_Unbounded_String (Label);
      G_Batch_Dest      := To_Unbounded_String (Dest_Desc);
      G_Batch_Is_Single := Is_Single;

      Set_Status ("Starting " & Label & " (0 / " & Trim (Natural'Image (Natural (Jobs.Length))) & ")...");
      G_Active_Batch := Start_Batch (Jobs => Jobs, Listener => G_Listener'Unchecked_Access);
      Refresh_Controls_State;
   end Launch_Background_Batch;

   procedure Handle_Worker_Batch_Update is
      Snap       : Batch_Snapshot;
      Has_Update : Boolean := False;
      Final      : Batch_Snapshot;
   begin
      G_Mailbox.Drain_Latest (Snap, Has_Update);
      if not Has_Update then
         return;
      end if;

      if not Snap.Is_Finished then
         Set_Status
           (To_String (G_Batch_Label) & ": "
            & Trim (Natural'Image (Snap.Done)) & " / "
            & Trim (Natural'Image (Snap.Total)) & " completed...");
         return;
      end if;

      if G_Active_Batch /= null then
         Wait_And_Destroy (G_Active_Batch, Final);
      else
         Final := Snap;
      end if;

      if Length (Final.First_Output) > 0 then
         Remember_Output (To_String (Final.First_Output));
      end if;

      Refresh_Controls_State;

      declare
         LF_Ch   : constant String := [1 => Character'Val (10)];
         Bg_Note : constant String :=
           (if Final.Has_Bg_Warning then
              LF_Ch & LF_Ch & "Note: External background WAV references were omitted in direct WAV synthesis."
            else "");
      begin
         if Final.Cancelled then
            Set_Status
              ("Cancelled (" & Trim (Natural'Image (Final.Succeeded))
               & " / " & Trim (Natural'Image (Final.Total)) & " completed before cancel).");
         elsif G_Batch_Is_Single then
            if Final.Succeeded > 0 then
               Set_Status
                 ("Saved: " & To_String (Final.First_Output)
                  & " (" & To_String (Final.Last_Detail) & ")");
            else
               Set_Status ("Error: " & To_String (Final.Last_Error));
               Show_Message_Utf8
                 (G_Main_Hwnd,
                  To_String (Final.Last_Error) & LF_Ch & To_String (Final.Last_Path),
                  "BWG Converter",
                  MB_OK or MB_ICONERROR);
            end if;
         else
            Set_Status
              ("Converted " & Trim (Natural'Image (Final.Succeeded))
               & " / " & Trim (Natural'Image (Final.Total))
               & " preset(s) " & To_String (G_Batch_Dest) & ".");
            Show_Message_Utf8
              (G_Main_Hwnd,
               "Converted " & Trim (Natural'Image (Final.Succeeded))
               & " of " & Trim (Natural'Image (Final.Total))
               & " preset(s) " & To_String (G_Batch_Dest) & "."
               & (if Length (Final.First_Output) > 0 then
                    LF_Ch & LF_Ch & "First output: " & To_String (Final.First_Output)
                  else "")
               & Bg_Note,
               "BWG Converter",
               MB_OK or MB_ICONINFO);
         end if;
      end;
   end Handle_Worker_Batch_Update;

   procedure Do_Browse_Open is
      Buf_Len  : constant size_t := 65_536;
      File_Buf : Wchar_Buf_Access := new Wchar_Buffer (0 .. Buf_Len - 1);
      Filter   : aliased constant Wchar_Buffer :=
        Utf8_To_Wide
          ("BrainWave Generator Files (*.bwg)" & Character'Val (0)
           & "*.bwg;*bwg" & Character'Val (0)
           & "All Files (*.*)" & Character'Val (0)
           & "*.*" & Character'Val (0));
      Title    : aliased constant Wchar_Buffer :=
        Utf8_To_Wide ("Add BrainWave Generator (.bwg) file(s) - hold Ctrl/Shift for multiple");
      Ofn      : aliased OPENFILENAMEW;

      Added_Files   : Natural := 0;
      Added_Presets : Natural := 0;
      Failed_Files  : Natural := 0;
      Skipped_Dups  : Natural := 0;
   begin
      if Is_Busy then
         Free_Wchars (File_Buf);
         return;
      end if;

      File_Buf.all := [others => wide_nul];

      Ofn.LStructSize := OPENFILENAMEW'Size / 8;
      Ofn.HwndOwner   := G_Main_Hwnd;
      Ofn.LpstrFilter := Filter (Filter'First)'Address;
      Ofn.LpstrFile   := File_Buf (0)'Address;
      Ofn.NMaxFile    := DWORD (Buf_Len);
      Ofn.LpstrTitle  := Title (Title'First)'Address;
      Ofn.Flags       := OFN_FILEMUSTEXIST
                         or OFN_PATHMUSTEXIST
                         or OFN_NOCHANGEDIR
                         or OFN_ALLOWMULTISELECT
                         or OFN_EXPLORER;

      if GetOpenFileNameW (Ofn'Access) /= 0 then
         declare
            First_Len : constant size_t := Wide_Len_At (File_Buf.all, 0);
            First_Str : constant String := Wide_To_Utf8 (File_Buf.all, 0);
            Next_Pos  : size_t          := First_Len + 1;
         begin
            if Next_Pos >= Buf_Len or else File_Buf (Next_Pos) = wide_nul then
               Add_Path_Or_Directory
                 (First_Str, Added_Files, Added_Presets, Failed_Files, Skipped_Dups);
            else
               while Next_Pos < Buf_Len and then File_Buf (Next_Pos) /= wide_nul loop
                  declare
                     W_Len : constant size_t := Wide_Len_At (File_Buf.all, Next_Pos);
                     Name  : constant String := Wide_To_Utf8 (File_Buf.all, Next_Pos);
                     Full  : constant String := Ada.Directories.Compose (First_Str, Name);
                  begin
                     Add_Path_Or_Directory
                       (Full, Added_Files, Added_Presets, Failed_Files, Skipped_Dups);
                     Next_Pos := Next_Pos + W_Len + 1;
                  end;
               end loop;
            end if;
         end;

         Finalize_Add_Batch (Added_Files, Added_Presets, Failed_Files, Skipped_Dups);
      end if;

      Free_Wchars (File_Buf);
   exception
      when others =>
         Free_Wchars (File_Buf);
         raise;
   end Do_Browse_Open;

   procedure Do_Convert_Selected (Fmt : Export_Format) is
      Sel      : LRESULT;
      Ref      : Preset_Ref;
      Safe     : Bounded_Name;
      File_Buf : aliased Wchar_Buffer (0 .. 1023) := [others => wide_nul];
      Gna_Filt : aliased constant Wchar_Buffer :=
        Utf8_To_Wide
          ("Gnaural Schedule (*.gnaural)" & Character'Val (0)
           & "*.gnaural" & Character'Val (0)
           & "All Files (*.*)" & Character'Val (0)
           & "*.*" & Character'Val (0));
      Wav_Filt : aliased constant Wchar_Buffer :=
        Utf8_To_Wide
          ("WAVE Audio (*.wav)" & Character'Val (0)
           & "*.wav" & Character'Val (0)
           & "All Files (*.*)" & Character'Val (0)
           & "*.*" & Character'Val (0));
      Ext_Str  : constant String := (if Fmt = Fmt_Wav then "wav" else "gnaural");
      Def_Ext  : aliased constant Wchar_Buffer := Utf8_To_Wide (Ext_Str);
      Title    : aliased constant Wchar_Buffer :=
        Utf8_To_Wide ((if Fmt = Fmt_Wav then "Save WAV Audio" else "Save Gnaural Schedule"));
      Ofn      : aliased OPENFILENAMEW;
   begin
      if Is_Busy or else G_Presets.Is_Empty then
         return;
      end if;

      Sel := SendMessageW (G_List_Presets, LB_GETCURSEL, 0, 0);
      if Sel < 0 or else Natural (Sel) >= Natural (G_Presets.Length) then
         return;
      end if;

      Ref := G_Presets (Positive (Sel + 1));
      declare
         LF_Rec : Loaded_File renames G_Files (Ref.File_Idx);
      begin
         if LF_Rec.Bytes = null then
            return;
         end if;

         Sanitize_Filename (LF_Rec.Catalog.Items (Ref.Preset_Idx).Name, Safe);
         declare
            Def_W : constant Wchar_Buffer :=
              Utf8_To_Wide (Safe.Data (1 .. Safe.Len) & "." & Ext_Str);
            Copy_Last : constant size_t := size_t'Min (Def_W'Last, 1022);
         begin
            for I in Def_W'First .. Copy_Last loop
               File_Buf (I) := Def_W (I);
            end loop;
         end;

         Ofn.LStructSize := OPENFILENAMEW'Size / 8;
         Ofn.HwndOwner   := G_Main_Hwnd;
         Ofn.LpstrFilter :=
           (if Fmt = Fmt_Wav then Wav_Filt (Wav_Filt'First)'Address
            else Gna_Filt (Gna_Filt'First)'Address);
         Ofn.LpstrFile   := File_Buf (0)'Address;
         Ofn.NMaxFile    := 1024;
         Ofn.LpstrTitle  := Title (Title'First)'Address;
         Ofn.LpstrDefExt := Def_Ext (Def_Ext'First)'Address;
         Ofn.Flags       := OFN_OVERWRITEPROMPT or OFN_PATHMUSTEXIST or OFN_NOCHANGEDIR;

         if GetSaveFileNameW (Ofn'Access) = 0 then
            return;
         end if;

         declare
            Out_Path : constant String := Wide_To_Utf8 (File_Buf);
            Use_Fmt  : constant Export_Format :=
              (if Has_Wav_Extension (Out_Path) then Fmt_Wav else Fmt);
            Jobs     : Job_Vectors.Vector;
         begin
            Jobs.Append
              (Batch_Job'
                 (Bytes         => LF_Rec.Bytes,
                  Header        => LF_Rec.Header,
                  Preset_Offset => LF_Rec.Catalog.Items (Ref.Preset_Idx).Offset,
                  Out_Path      => To_Unbounded_String (Out_Path),
                  Out_Dir       => Null_Unbounded_String,
                  Fmt           => Use_Fmt,
                  Normalize     => Is_Normalize_Checked,
                  Max_Seconds   => Get_Wav_Max_Seconds));

            Launch_Background_Batch
              (Jobs      => Jobs,
               Label     => (if Use_Fmt = Fmt_Wav then "Rendering WAV" else "Converting Gnaural"),
               Dest_Desc => "to " & Out_Path,
               Is_Single => True);
         end;
      end;
   end Do_Convert_Selected;

   procedure Do_Convert_All_In_Place (Fmt : Export_Format) is
      Total_P : constant Natural := Natural (G_Presets.Length);
      Safe    : Bounded_Name;
      Norm    : constant Boolean := Is_Normalize_Checked;
      Max_Sec : constant Natural := Get_Wav_Max_Seconds;
      Ext_Str : constant String  := (if Fmt = Fmt_Wav then "wav" else "gnaural");
      Sub_Sfx : constant String  := (if Fmt = Fmt_Wav then "_wav" else "_gnaural");
      Jobs    : Job_Vectors.Vector;
   begin
      if Is_Busy or else Total_P = 0 then
         return;
      end if;

      for F_Idx in 1 .. Natural (G_Files.Length) loop
         declare
            LF_Rec     : Loaded_File renames G_Files (F_Idx);
            Src_Path   : constant String  := To_String (LF_Rec.Path);
            Src_Dir    : constant String  := Ada.Directories.Containing_Directory (Src_Path);
            Multi      : constant Boolean := LF_Rec.Catalog.Count > 1;
            Target_Dir : constant String  :=
              (if Multi then
                 Ada.Directories.Compose (Src_Dir, Strip_Extension (Src_Path) & Sub_Sfx)
               else
                 Src_Dir);
         begin
            if LF_Rec.Bytes /= null then
               for P_Idx in 1 .. LF_Rec.Catalog.Count loop
                  Sanitize_Filename (LF_Rec.Catalog.Items (P_Idx).Name, Safe);
                  declare
                     Base_Name : constant String :=
                       (if Multi then
                          Pad2 (P_Idx) & "_" & Safe.Data (1 .. Safe.Len)
                        else
                          Safe.Data (1 .. Safe.Len));
                     File_Path : constant String :=
                       Ada.Directories.Compose
                         (Containing_Directory => Target_Dir,
                          Name      => Base_Name,
                          Extension => Ext_Str);
                  begin
                     Jobs.Append
                       (Batch_Job'
                          (Bytes         => LF_Rec.Bytes,
                           Header        => LF_Rec.Header,
                           Preset_Offset => LF_Rec.Catalog.Items (P_Idx).Offset,
                           Out_Path      => To_Unbounded_String (File_Path),
                           Out_Dir       => (if Multi then To_Unbounded_String (Target_Dir)
                                             else Null_Unbounded_String),
                           Fmt           => Fmt,
                           Normalize     => Norm,
                           Max_Seconds   => Max_Sec));
                  end;
               end loop;
            end if;
         end;
      end loop;

      Launch_Background_Batch
        (Jobs      => Jobs,
         Label     => "Batch converting to ." & Ext_Str,
         Dest_Desc => "to ." & Ext_Str & " alongside source .bwg file(s)",
         Is_Single => False);
   end Do_Convert_All_In_Place;

   procedure Do_Convert_All (Fmt : Export_Format) is
      Disp_Buf : aliased Wchar_Buffer (0 .. 1023) := [others => wide_nul];
      Path_Buf : aliased Wchar_Buffer (0 .. 1023) := [others => wide_nul];
      Ext_Str  : constant String := (if Fmt = Fmt_Wav then "wav" else "gnaural");
      Title    : aliased constant Wchar_Buffer :=
        Utf8_To_Wide ("Select output folder for all converted ." & Ext_Str & " files");
      Bi       : aliased BROWSEINFOW;
      Pidl     : System.Address;
      Total_P  : constant Natural := Natural (G_Presets.Length);
      Safe     : Bounded_Name;
   begin
      if Is_Busy or else Total_P = 0 then
         return;
      end if;

      Bi.HwndOwner      := G_Main_Hwnd;
      Bi.PszDisplayName := Disp_Buf (0)'Address;
      Bi.LpszTitle      := Title (Title'First)'Address;
      Bi.UlFlags        := BIF_RETURNONLYFSDIRS or BIF_NEWDIALOGSTYLE;

      Pidl := SHBrowseForFolderW (Bi'Access);
      if Pidl = Null_Handle then
         return;
      end if;

      if SHGetPathFromIDListW (Pidl, Path_Buf (0)'Address) = 0 then
         CoTaskMemFree (Pidl);
         return;
      end if;
      CoTaskMemFree (Pidl);

      declare
         Out_Dir : constant String  := Wide_To_Utf8 (Path_Buf);
         Norm    : constant Boolean := Is_Normalize_Checked;
         Max_Sec : constant Natural := Get_Wav_Max_Seconds;
         Jobs    : Job_Vectors.Vector;
      begin
         for I in 1 .. Total_P loop
            declare
               Ref    : constant Preset_Ref := G_Presets (I);
               LF_Rec : Loaded_File renames G_Files (Ref.File_Idx);
            begin
               if LF_Rec.Bytes /= null then
                  Sanitize_Filename (LF_Rec.Catalog.Items (Ref.Preset_Idx).Name, Safe);
                  declare
                     Base_Name : constant String :=
                       (if Total_P = 1 then
                          Safe.Data (1 .. Safe.Len)
                        else
                          Pad2 (I) & "_" & Safe.Data (1 .. Safe.Len));
                     File_Path : constant String :=
                       Ada.Directories.Compose
                         (Containing_Directory => Out_Dir,
                          Name      => Base_Name,
                          Extension => Ext_Str);
                  begin
                     Jobs.Append
                       (Batch_Job'
                          (Bytes         => LF_Rec.Bytes,
                           Header        => LF_Rec.Header,
                           Preset_Offset => LF_Rec.Catalog.Items (Ref.Preset_Idx).Offset,
                           Out_Path      => To_Unbounded_String (File_Path),
                           Out_Dir       => To_Unbounded_String (Out_Dir),
                           Fmt           => Fmt,
                           Normalize     => Norm,
                           Max_Seconds   => Max_Sec));
                  end;
               end if;
            end;
         end loop;

         Launch_Background_Batch
           (Jobs      => Jobs,
            Label     => "Batch converting to ." & Ext_Str,
            Dest_Desc => "(." & Ext_Str & ") into " & Out_Dir,
            Is_Single => False);
      end;
   end Do_Convert_All;

   procedure Do_Open_In_Gnaural is
      Gnaural_Exe : constant String := "C:\Program Files (x86)\Gnaural\gnaural.exe";
      Op_W        : aliased constant Wchar_Buffer := Utf8_To_Wide ("open");
      Empty_W     : aliased constant Wchar_Buffer := Utf8_To_Wide ("");
      Dummy_H     : HINSTANCE;
      pragma Unreferenced (Dummy_H);
   begin
      if Length (G_Last_Output) = 0 then
         return;
      end if;

      declare
         Target : constant String := To_String (G_Last_Output);
      begin
         if not Has_Wav_Extension (Target)
           and then Ada.Directories.Exists (Gnaural_Exe)
         then
            declare
               Exe_W   : aliased constant Wchar_Buffer := Utf8_To_Wide (Gnaural_Exe);
               Param_W : aliased constant Wchar_Buffer := Utf8_To_Wide ("""" & Target & """");
            begin
               Dummy_H := ShellExecuteW
                 (G_Main_Hwnd, Op_W (0)'Address, Exe_W (0)'Address,
                  Param_W (0)'Address, Null_Handle, SW_SHOW);
            end;
         else
            declare
               Target_W : aliased constant Wchar_Buffer := Utf8_To_Wide (Target);
            begin
               Dummy_H := ShellExecuteW
                 (G_Main_Hwnd, Op_W (0)'Address, Target_W (0)'Address,
                  Empty_W (0)'Address, Null_Handle, SW_SHOW);
            end;
         end if;
      end;
   end Do_Open_In_Gnaural;

   procedure Apply_Font (Ctrl : HWND_T) is
      Dummy : LRESULT;
      pragma Unreferenced (Dummy);
   begin
      if G_Font /= Null_Handle and then Ctrl /= Null_Handle then
         Dummy := SendMessageW (Ctrl, WM_SETFONT, Addr_To_WPARAM (G_Font), 1);
      end if;
   end Apply_Font;

   function Make_Child
     (ExStyle    : DWORD;
      Class_Name : String;
      Caption    : String;
      Style      : DWORD;
      X, Y, W, H : Interfaces.C.int;
      Parent     : HWND_T;
      Id         : WPARAM) return HWND_T
   is
      Class_W : aliased constant Wchar_Buffer := Utf8_To_Wide (Class_Name);
      Cap_W   : aliased constant Wchar_Buffer := Utf8_To_Wide (Caption);
      Ctrl    : constant HWND_T :=
        CreateWindowExW
          (ExStyle, Class_W (0)'Address, Cap_W (0)'Address,
           WS_CHILD or WS_VISIBLE or Style,
           X, Y, W, H, Parent, Id_To_HMENU (Id), G_Inst, Null_Handle);
   begin
      Apply_Font (Ctrl);
      return Ctrl;
   end Make_Child;

   function Window_Proc
     (Hwnd : HWND_T; Msg : UINT; Wp : WPARAM; Lp : LPARAM) return LRESULT
   with Convention => Stdcall;

   function Window_Proc
     (Hwnd : HWND_T; Msg : UINT; Wp : WPARAM; Lp : LPARAM) return LRESULT
   is
      Dummy_H : HWND_T;
      Dummy_L : LRESULT;
      Dummy_B : BOOL;
      pragma Unreferenced (Dummy_H, Dummy_L, Dummy_B);
   begin
      case Msg is
         when WM_CREATE =>
            G_Main_Hwnd := Hwnd;
            declare
               Font_W : aliased constant Wchar_Buffer := Utf8_To_Wide ("Segoe UI");
            begin
               G_Font := CreateFontW
                 (-13, 0, 0, 0, 400, 0, 0, 0, 1, 0, 0, 5, 0, Font_W (0)'Address);
            end;

            Dummy_H := Make_Child
              (0, "STATIC", "BrainWave Generator files (.bwg) - select multiple or drag && drop files/folders here:",
               0, 16, 14, 590, 20, Hwnd, 200);

            G_Edit_Input := Make_Child
              (WS_EX_CLIENTEDGE, "EDIT", "",
               ES_READONLY or ES_AUTOHSCROLL,
               16, 36, 404, 26, Hwnd, ID_EDIT_INPUT);

            G_Btn_Browse := Make_Child
              (0, "BUTTON", "Add Files...",
               BS_PUSHBUTTON or WS_TABSTOP,
               428, 35, 96, 28, Hwnd, ID_BTN_BROWSE);

            G_Btn_Clear := Make_Child
              (0, "BUTTON", "Clear",
               BS_PUSHBUTTON or WS_TABSTOP,
               532, 35, 74, 28, Hwnd, ID_BTN_CLEAR);

            Dummy_H := Make_Child
              (0, "STATIC", "Presets:",
               0, 16, 72, 200, 20, Hwnd, 201);

            G_List_Presets := Make_Child
              (WS_EX_CLIENTEDGE, "LISTBOX", "",
               LBS_NOTIFY or WS_VSCROLL or WS_BORDER or WS_TABSTOP,
               16, 94, 590, 166, Hwnd, ID_LIST_PRESETS);

            Dummy_H := Make_Child
              (0, "STATIC", "Preset Details:",
               0, 16, 268, 200, 20, Hwnd, 202);

            G_Edit_Desc := Make_Child
              (WS_EX_CLIENTEDGE, "EDIT", "",
               ES_MULTILINE or ES_READONLY or WS_VSCROLL,
               16, 290, 590, 108, Hwnd, ID_EDIT_DESC);

            G_Chk_Norm := Make_Child
              (0, "BUTTON", "Normalize multi-voice volumes (prevents clipping)",
               BS_AUTOCHECKBOX or WS_TABSTOP,
               16, 406, 380, 22, Hwnd, ID_CHK_NORM);
            Dummy_L := SendMessageW (G_Chk_Norm, BM_SETCHECK, BST_CHECKED, 0);

            Dummy_H := Make_Child
              (0, "STATIC", "WAV cap (min):",
               0, 412, 408, 92, 20, Hwnd, 203);

            G_Edit_Wav_Min := Make_Child
              (WS_EX_CLIENTEDGE, "EDIT", "10",
               ES_NUMBER or WS_TABSTOP,
               508, 404, 44, 24, Hwnd, ID_EDIT_WAV_MIN);

            Dummy_H := Make_Child
              (0, "STATIC", "(0=auto)",
               0, 558, 408, 54, 20, Hwnd, 204);

            G_Btn_Conv_Here := Make_Child
              (0, "BUTTON", "All -> Gnaural",
               BS_DEFPUSHBUTTON or WS_TABSTOP,
               16, 438, 130, 32, Hwnd, ID_BTN_CONV_HERE);

            G_Btn_Conv_All := Make_Child
              (0, "BUTTON", "All Gnaural to Folder...",
               BS_PUSHBUTTON or WS_TABSTOP,
               154, 438, 162, 32, Hwnd, ID_BTN_CONV_ALL);

            G_Btn_Conv_One := Make_Child
              (0, "BUTTON", "Selected -> Gnaural...",
               BS_PUSHBUTTON or WS_TABSTOP,
               324, 438, 142, 32, Hwnd, ID_BTN_CONV_ONE);

            G_Btn_Open_Gna := Make_Child
              (0, "BUTTON", "Open Last Output",
               BS_PUSHBUTTON or WS_TABSTOP,
               474, 438, 132, 32, Hwnd, ID_BTN_OPEN_GNA);

            G_Btn_Wav_Here := Make_Child
              (0, "BUTTON", "All -> WAV",
               BS_PUSHBUTTON or WS_TABSTOP,
               16, 476, 130, 32, Hwnd, ID_BTN_WAV_HERE);

            G_Btn_Wav_All := Make_Child
              (0, "BUTTON", "All WAV to Folder...",
               BS_PUSHBUTTON or WS_TABSTOP,
               154, 476, 162, 32, Hwnd, ID_BTN_WAV_ALL);

            G_Btn_Wav_One := Make_Child
              (0, "BUTTON", "Selected -> WAV...",
               BS_PUSHBUTTON or WS_TABSTOP,
               324, 476, 142, 32, Hwnd, ID_BTN_WAV_ONE);

            G_Btn_Cancel := Make_Child
              (0, "BUTTON", "Cancel Export",
               BS_PUSHBUTTON or WS_TABSTOP,
               474, 476, 132, 32, Hwnd, ID_BTN_CANCEL);

            G_Lbl_Status := Make_Child
              (0, "STATIC", "Click 'Add Files...' or drag && drop one or more .bwg files (or a folder).",
               0, 16, 516, 590, 22, Hwnd, ID_LBL_STATUS);

            Refresh_Controls_State;
            return 0;

         when WM_APP_WORKER_BATCH =>
            Handle_Worker_Batch_Update;
            return 0;

         when WM_COMMAND =>
            declare
               Ctrl_Id : constant Unsigned_32 := Unsigned_32 (Wp and 16#FFFF#);
               Code    : constant Unsigned_32 := Unsigned_32 ((Wp / 65_536) and 16#FFFF#);
            begin
               case Ctrl_Id is
                  when ID_BTN_BROWSE =>
                     Do_Browse_Open;
                  when ID_BTN_CLEAR =>
                     Clear_All_Files;
                  when ID_LIST_PRESETS =>
                     if Code = LBN_SELCHANGE then
                        Update_Selected_Preset_Details;
                     elsif Code = LBN_DBLCLK then
                        Do_Convert_Selected (Fmt_Gnaural);
                     end if;
                  when ID_BTN_CONV_HERE =>
                     Do_Convert_All_In_Place (Fmt_Gnaural);
                  when ID_BTN_CONV_ONE =>
                     Do_Convert_Selected (Fmt_Gnaural);
                  when ID_BTN_CONV_ALL =>
                     Do_Convert_All (Fmt_Gnaural);
                  when ID_BTN_WAV_HERE =>
                     Do_Convert_All_In_Place (Fmt_Wav);
                  when ID_BTN_WAV_ONE =>
                     Do_Convert_Selected (Fmt_Wav);
                  when ID_BTN_WAV_ALL =>
                     Do_Convert_All (Fmt_Wav);
                  when ID_BTN_OPEN_GNA =>
                     Do_Open_In_Gnaural;
                  when ID_BTN_CANCEL =>
                     if G_Active_Batch /= null then
                        Request_Cancel (G_Active_Batch);
                        Set_Status ("Cancelling export...");
                     end if;
                  when others =>
                     null;
               end case;
            end;
            return 0;

         when WM_DROPFILES =>
            declare
               Drop          : constant HDROP := WPARAM_To_HDROP (Wp);
               Added_Files   : Natural        := 0;
               Added_Presets : Natural        := 0;
               Failed_Files  : Natural        := 0;
               Skipped_Dups  : Natural        := 0;
            begin
               begin
                  if not Is_Busy then
                     declare
                        Count : constant UINT :=
                          DragQueryFileW (Drop, 16#FFFF_FFFF#, Null_Handle, 0);
                     begin
                        if Count > 0 then
                           for I in 0 .. Count - 1 loop
                              declare
                                 Buf : aliased Wchar_Buffer (0 .. 1023) := [others => wide_nul];
                                 Got : constant UINT :=
                                   DragQueryFileW (Drop, I, Buf (0)'Address, 1024);
                              begin
                                 if Got > 0 then
                                    Add_Path_Or_Directory
                                      (Wide_To_Utf8 (Buf),
                                       Added_Files, Added_Presets, Failed_Files, Skipped_Dups);
                                 end if;
                              end;
                           end loop;
                        end if;
                     end;
                  end if;
                  DragFinish (Drop);
               exception
                  when others =>
                     DragFinish (Drop);
                     raise;
               end;

               if not Is_Busy then
                  Finalize_Add_Batch (Added_Files, Added_Presets, Failed_Files, Skipped_Dups);
               end if;
            end;
            return 0;

         when WM_CLOSE =>
            if G_Active_Batch /= null then
               declare
                  Final : Batch_Snapshot;
               begin
                  Set_Status ("Stopping active workers before exit...");
                  Request_Cancel (G_Active_Batch);
                  Wait_And_Destroy (G_Active_Batch, Final);
               end;
            end if;
            Dummy_B := DestroyWindow (Hwnd);
            return 0;

         when WM_DESTROY =>
            if G_Font /= Null_Handle then
               Dummy_B := DeleteObject (G_Font);
               G_Font  := Null_Handle;
            end if;
            PostQuitMessage (0);
            return 0;

         when others =>
            return DefWindowProcW (Hwnd, Msg, Wp, Lp);
      end case;
   exception
      when E : others =>
         --  Never allow Ada exceptions to propagate across the raw Win32 Stdcall ABI.
         Set_Status ("Internal error: " & Ada.Exceptions.Exception_Message (E));
         return 0;
   end Window_Proc;

   Class_Name_W  : aliased constant Wchar_Buffer := Utf8_To_Wide ("Bwg2GnauralGuiClass");
   Window_Name_W : aliased constant Wchar_Buffer := Utf8_To_Wide ("BWG to Gnaural / WAV Converter");
   Wc            : aliased WNDCLASSEXW;
   Atom          : Unsigned_16;
   Hwnd          : HWND_T;
   Msg_Item      : aliased MSG_Struct;
   Com_Hr        : Interfaces.C.long;
   Com_Init_Ok   : Boolean := False;
   Dummy_B       : BOOL;
   Dummy_L       : LRESULT;
   pragma Unreferenced (Dummy_B, Dummy_L);
begin
   Dummy_B     := SetProcessDPIAware;
   Com_Hr      := CoInitializeEx (Null_Handle, COINIT_APARTMENTTHREADED);
   Com_Init_Ok := Com_Hr >= 0;

   G_Inst       := GetModuleHandleW (Null_Handle);
   G_Preset_Ptr := new Bwg_Preset;

   Wc.CbSize        := WNDCLASSEXW'Size / 8;
   Wc.LpfnWndProc   := Window_Proc'Unrestricted_Access;
   Wc.HInstance_Val := G_Inst;
   Wc.HIcon_Val     := LoadIconW (Null_Handle, IDI_APPLICATION);
   Wc.HCursor_Val   := LoadCursorW (Null_Handle, IDC_ARROW);
   Wc.HbrBackground := GetSysColorBrush (COLOR_BTNFACE);
   Wc.LpszClassName := Class_Name_W (0)'Address;
   Wc.HIconSm       := Wc.HIcon_Val;

   Atom := RegisterClassExW (Wc'Access);
   if Atom = 0 then
      Free_Preset (G_Preset_Ptr);
      if Com_Init_Ok then
         CoUninitialize;
      end if;
      return;
   end if;

   Hwnd := CreateWindowExW
     (ExStyle    => WS_EX_ACCEPTFILES,
      ClassName  => Class_Name_W (0)'Address,
      WindowName => Window_Name_W (0)'Address,
      Style      => WS_OVERLAPPED or WS_CAPTION or WS_SYSMENU or WS_MINIMIZEBOX,
      X          => CW_USEDEFAULT,
      Y          => CW_USEDEFAULT,
      W          => 636,
      H          => 584,
      Parent     => Null_Handle,
      Menu       => Null_Handle,
      Inst       => G_Inst,
      Param      => Null_Handle);

   if Hwnd /= Null_Handle then
      Dummy_B := ShowWindow (Hwnd, SW_SHOW);
      Dummy_B := UpdateWindow (Hwnd);

      while GetMessageW (Msg_Item'Access, Null_Handle, 0, 0) > 0 loop
         Dummy_B := TranslateMessage (Msg_Item'Access);
         Dummy_L := DispatchMessageW (Msg_Item'Access);
      end loop;
   end if;

   if G_Active_Batch /= null then
      declare
         Final : Batch_Snapshot;
      begin
         Request_Cancel (G_Active_Batch);
         Wait_And_Destroy (G_Active_Batch, Final);
      end;
   end if;

   Free_All_Loaded_Files;
   Free_Preset (G_Preset_Ptr);
   if Com_Init_Ok then
      CoUninitialize;
   end if;
end Gui_Main;
