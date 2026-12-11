pragma SPARK_Mode (Off);

with Ada.Characters.Handling;
with Ada.Containers.Vectors;
with Ada.Directories;
with Ada.Strings.Fixed;
with Ada.Strings.Unbounded;
with Ada.Unchecked_Conversion;
with Ada.Unchecked_Deallocation;
with Interfaces;
with Interfaces.C;
with Interfaces.C.Strings;
with System;
with System.Storage_Elements;
with Bwg_File_IO;       use Bwg_File_IO;
with Bwg_Parser;        use Bwg_Parser;
with Bwg_Types;         use Bwg_Types;
with Bwg_Wav_Synth;     use Bwg_Wav_Synth;
with Gnaural_Converter; use Gnaural_Converter;
with Gnaural_Xml;       use Gnaural_Xml;

procedure Gui_Main is
   use Ada.Strings.Unbounded;
   use Interfaces;
   use Interfaces.C;
   use System;
   use System.Storage_Elements;

   subtype HWND_T    is System.Address;
   subtype HINSTANCE is System.Address;
   subtype HICON     is System.Address;
   subtype HCURSOR   is System.Address;
   subtype HBRUSH    is System.Address;
   subtype HMENU     is System.Address;
   subtype HFONT     is System.Address;
   subtype HDROP     is System.Address;
   subtype WPARAM    is Unsigned_64;
   subtype LPARAM    is Integer_64;
   subtype LRESULT   is Integer_64;
   subtype UINT      is Unsigned_32;
   subtype DWORD     is Unsigned_32;
   subtype BOOL      is Interfaces.C.int;

   Null_Handle : constant System.Address := System.Null_Address;

   --  Window messages & styles
   WM_CREATE         : constant UINT := 16#0001#;
   WM_DESTROY        : constant UINT := 16#0002#;
   WM_SETFONT        : constant UINT := 16#0030#;
   WM_COMMAND        : constant UINT := 16#0111#;
   WM_DROPFILES      : constant UINT := 16#0233#;

   WS_OVERLAPPED     : constant DWORD := 16#0000_0000#;
   WS_CAPTION        : constant DWORD := 16#00C0_0000#;
   WS_SYSMENU        : constant DWORD := 16#0008_0000#;
   WS_MINIMIZEBOX    : constant DWORD := 16#0002_0000#;
   WS_CHILD          : constant DWORD := 16#4000_0000#;
   WS_VISIBLE        : constant DWORD := 16#1000_0000#;
   WS_TABSTOP        : constant DWORD := 16#0001_0000#;
   WS_VSCROLL        : constant DWORD := 16#0020_0000#;
   WS_BORDER         : constant DWORD := 16#0080_0000#;

   WS_EX_CLIENTEDGE  : constant DWORD := 16#0000_0200#;
   WS_EX_ACCEPTFILES : constant DWORD := 16#0000_0010#;

   BS_PUSHBUTTON     : constant DWORD := 16#0000_0000#;
   BS_DEFPUSHBUTTON  : constant DWORD := 16#0000_0001#;
   BS_AUTOCHECKBOX   : constant DWORD := 16#0000_0003#;
   BM_GETCHECK       : constant UINT  := 16#00F0#;
   BM_SETCHECK       : constant UINT  := 16#00F1#;
   BST_CHECKED       : constant WPARAM := 1;

   ES_MULTILINE      : constant DWORD := 16#0004#;
   ES_AUTOHSCROLL    : constant DWORD := 16#0080#;
   ES_READONLY       : constant DWORD := 16#0800#;
   ES_NUMBER         : constant DWORD := 16#2000#;

   LBS_NOTIFY        : constant DWORD := 16#0001#;
   LB_ADDSTRING      : constant UINT  := 16#0180#;
   LB_RESETCONTENT   : constant UINT  := 16#0184#;
   LB_SETCURSEL      : constant UINT  := 16#0186#;
   LB_GETCURSEL      : constant UINT  := 16#0188#;
   LBN_SELCHANGE     : constant Unsigned_32 := 1;
   LBN_DBLCLK        : constant Unsigned_32 := 2;

   SW_SHOW           : constant Interfaces.C.int := 5;
   CW_USEDEFAULT     : constant Interfaces.C.int := -2_147_483_648;
   COLOR_BTNFACE     : constant Interfaces.C.int := 15;
   IDC_ARROW         : constant System.Address := To_Address (32_512);
   IDI_APPLICATION   : constant System.Address := To_Address (32_512);

   MB_OK             : constant UINT := 16#0000#;
   MB_ICONERROR      : constant UINT := 16#0010#;
   MB_ICONINFO       : constant UINT := 16#0040#;

   OFN_OVERWRITEPROMPT  : constant DWORD := 16#0000_0002#;
   OFN_NOCHANGEDIR      : constant DWORD := 16#0000_0008#;
   OFN_ALLOWMULTISELECT : constant DWORD := 16#0000_0200#;
   OFN_PATHMUSTEXIST    : constant DWORD := 16#0000_0800#;
   OFN_FILEMUSTEXIST    : constant DWORD := 16#0000_1000#;
   OFN_EXPLORER         : constant DWORD := 16#0008_0000#;

   BIF_RETURNONLYFSDIRS : constant UINT := 16#0001#;
   BIF_NEWDIALOGSTYLE   : constant UINT := 16#0040#;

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
   ID_LBL_STATUS     : constant := 109;

   type WNDPROC is access function
     (Hwnd : HWND_T; Msg : UINT; Wp : WPARAM; Lp : LPARAM) return LRESULT
   with Convention => Stdcall;

   type WNDCLASSEXA is record
      CbSize        : UINT := 80;
      Style         : UINT := 0;
      LpfnWndProc   : WNDPROC := null;
      CbClsExtra    : Interfaces.C.int := 0;
      CbWndExtra    : Interfaces.C.int := 0;
      HInstance_Val : HINSTANCE := Null_Handle;
      HIcon_Val     : HICON := Null_Handle;
      HCursor_Val   : HCURSOR := Null_Handle;
      HbrBackground : HBRUSH := Null_Handle;
      LpszMenuName  : Interfaces.C.Strings.chars_ptr := Interfaces.C.Strings.Null_Ptr;
      LpszClassName : Interfaces.C.Strings.chars_ptr := Interfaces.C.Strings.Null_Ptr;
      HIconSm       : HICON := Null_Handle;
   end record
   with Convention => C;

   type POINT is record
      X : Interfaces.C.long := 0;
      Y : Interfaces.C.long := 0;
   end record
   with Convention => C;

   type MSG_Struct is record
      Hwnd     : HWND_T := Null_Handle;
      Message  : UINT := 0;
      WParam_V : WPARAM := 0;
      LParam_V : LPARAM := 0;
      Time     : DWORD := 0;
      Pt       : POINT;
   end record
   with Convention => C;

   type OPENFILENAMEA is record
      LStructSize       : DWORD := 152;
      HwndOwner         : HWND_T := Null_Handle;
      HInstance_V       : HINSTANCE := Null_Handle;
      LpstrFilter       : System.Address := Null_Handle;
      LpstrCustomFilter : System.Address := Null_Handle;
      NMaxCustFilter    : DWORD := 0;
      NFilterIndex      : DWORD := 1;
      LpstrFile         : System.Address := Null_Handle;
      NMaxFile          : DWORD := 0;
      LpstrFileTitle    : System.Address := Null_Handle;
      NMaxFileTitle     : DWORD := 0;
      LpstrInitialDir   : System.Address := Null_Handle;
      LpstrTitle        : System.Address := Null_Handle;
      Flags             : DWORD := 0;
      NFileOffset       : Unsigned_16 := 0;
      NFileExtension    : Unsigned_16 := 0;
      LpstrDefExt       : System.Address := Null_Handle;
      LCustData         : LPARAM := 0;
      LpfnHook          : System.Address := Null_Handle;
      LpTemplateName    : System.Address := Null_Handle;
      PvReserved        : System.Address := Null_Handle;
      DwReserved        : DWORD := 0;
      FlagsEx           : DWORD := 0;
   end record
   with Convention => C;

   type BROWSEINFOA is record
      HwndOwner      : HWND_T := Null_Handle;
      PidlRoot       : System.Address := Null_Handle;
      PszDisplayName : System.Address := Null_Handle;
      LpszTitle      : System.Address := Null_Handle;
      UlFlags        : UINT := 0;
      Lpfn           : System.Address := Null_Handle;
      LParam_V       : LPARAM := 0;
      IImage         : Interfaces.C.int := 0;
   end record
   with Convention => C;

   function GetModuleHandleA (Name : System.Address) return HINSTANCE
   with Import, Convention => Stdcall, External_Name => "GetModuleHandleA";

   function LoadCursorA (Hinst : HINSTANCE; Name : System.Address) return HCURSOR
   with Import, Convention => Stdcall, External_Name => "LoadCursorA";

   function LoadIconA (Hinst : HINSTANCE; Name : System.Address) return HICON
   with Import, Convention => Stdcall, External_Name => "LoadIconA";

   function GetSysColorBrush (Index : Interfaces.C.int) return HBRUSH
   with Import, Convention => Stdcall, External_Name => "GetSysColorBrush";

   function RegisterClassExA (Wc : access constant WNDCLASSEXA) return Unsigned_16
   with Import, Convention => Stdcall, External_Name => "RegisterClassExA";

   function CreateWindowExA
     (ExStyle    : DWORD;
      ClassName  : Interfaces.C.char_array;
      WindowName : Interfaces.C.char_array;
      Style      : DWORD;
      X, Y, W, H : Interfaces.C.int;
      Parent     : HWND_T;
      Menu       : HMENU;
      Inst       : HINSTANCE;
      Param      : System.Address) return HWND_T
   with Import, Convention => Stdcall, External_Name => "CreateWindowExA";

   function ShowWindow (Hwnd : HWND_T; Cmd : Interfaces.C.int) return BOOL
   with Import, Convention => Stdcall, External_Name => "ShowWindow";

   function UpdateWindow (Hwnd : HWND_T) return BOOL
   with Import, Convention => Stdcall, External_Name => "UpdateWindow";

   function GetMessageA
     (M : access MSG_Struct; H : HWND_T; Min, Max : UINT) return BOOL
   with Import, Convention => Stdcall, External_Name => "GetMessageA";

   function TranslateMessage (M : access constant MSG_Struct) return BOOL
   with Import, Convention => Stdcall, External_Name => "TranslateMessage";

   function DispatchMessageA (M : access constant MSG_Struct) return LRESULT
   with Import, Convention => Stdcall, External_Name => "DispatchMessageA";

   procedure PostQuitMessage (Code : Interfaces.C.int)
   with Import, Convention => Stdcall, External_Name => "PostQuitMessage";

   function DefWindowProcA
     (Hwnd : HWND_T; Msg : UINT; Wp : WPARAM; Lp : LPARAM) return LRESULT
   with Import, Convention => Stdcall, External_Name => "DefWindowProcA";

   function SendMessageA
     (Hwnd : HWND_T; Msg : UINT; Wp : WPARAM; Lp : LPARAM) return LRESULT
   with Import, Convention => Stdcall, External_Name => "SendMessageA";

   function SetWindowTextA
     (Hwnd : HWND_T; Text : Interfaces.C.char_array) return BOOL
   with Import, Convention => Stdcall, External_Name => "SetWindowTextA";

   function GetWindowTextA
     (Hwnd : HWND_T; Buf : System.Address; Max_Count : Interfaces.C.int) return Interfaces.C.int
   with Import, Convention => Stdcall, External_Name => "GetWindowTextA";

   function EnableWindow (Hwnd : HWND_T; Enable : BOOL) return BOOL
   with Import, Convention => Stdcall, External_Name => "EnableWindow";

   function MessageBoxA
     (Hwnd    : HWND_T;
      Text    : Interfaces.C.char_array;
      Caption : Interfaces.C.char_array;
      Flags   : UINT) return Interfaces.C.int
   with Import, Convention => Stdcall, External_Name => "MessageBoxA";

   function CreateFontA
     (Height, Width, Escapement, Orientation, Weight : Interfaces.C.int;
      Italic, Underline, StrikeOut, CharSet, OutPrec, ClipPrec, Quality, Pitch : DWORD;
      Face : Interfaces.C.char_array) return HFONT
   with Import, Convention => Stdcall, External_Name => "CreateFontA";

   function DeleteObject (Obj : System.Address) return BOOL
   with Import, Convention => Stdcall, External_Name => "DeleteObject";

   function GetOpenFileNameA (Ofn : access OPENFILENAMEA) return BOOL
   with Import, Convention => Stdcall, External_Name => "GetOpenFileNameA";

   function GetSaveFileNameA (Ofn : access OPENFILENAMEA) return BOOL
   with Import, Convention => Stdcall, External_Name => "GetSaveFileNameA";

   function SHBrowseForFolderA (Bi : access BROWSEINFOA) return System.Address
   with Import, Convention => Stdcall, External_Name => "SHBrowseForFolderA";

   function SHGetPathFromIDListA
     (Pidl : System.Address; Path : System.Address) return BOOL
   with Import, Convention => Stdcall, External_Name => "SHGetPathFromIDListA";

   procedure CoTaskMemFree (Pv : System.Address)
   with Import, Convention => Stdcall, External_Name => "CoTaskMemFree";

   function DragQueryFileA
     (Drop  : HDROP;
      Index : UINT;
      Buf   : System.Address;
      Size  : UINT) return UINT
   with Import, Convention => Stdcall, External_Name => "DragQueryFileA";

   procedure DragFinish (Drop : HDROP)
   with Import, Convention => Stdcall, External_Name => "DragFinish";

   function ShellExecuteA
     (Hwnd   : HWND_T;
      Op     : Interfaces.C.char_array;
      File   : Interfaces.C.char_array;
      Params : Interfaces.C.char_array;
      Dir    : System.Address;
      Show   : Interfaces.C.int) return HINSTANCE
   with Import, Convention => Stdcall, External_Name => "ShellExecuteA";

   function To_HMENU is new Ada.Unchecked_Conversion (Unsigned_64, HMENU);
   function To_LPARAM is new Ada.Unchecked_Conversion (System.Address, LPARAM);
   function To_WPARAM is new Ada.Unchecked_Conversion (System.Address, WPARAM);
   function To_HDROP is new Ada.Unchecked_Conversion (WPARAM, HDROP);

   --  Multi-file application state
   type Preset_Access   is access Bwg_Preset;
   type Schedule_Access is access Gnaural_Schedule;
   procedure Free_Preset is new Ada.Unchecked_Deallocation (Bwg_Preset, Preset_Access);
   procedure Free_Schedule is new Ada.Unchecked_Deallocation (Gnaural_Schedule, Schedule_Access);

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
   G_Font           : HFONT := Null_Handle;
   G_Main_Hwnd      : HWND_T := Null_Handle;
   G_Edit_Input     : HWND_T := Null_Handle;
   G_Btn_Clear      : HWND_T := Null_Handle;
   G_List_Presets   : HWND_T := Null_Handle;
   G_Edit_Desc      : HWND_T := Null_Handle;
   G_Chk_Norm       : HWND_T := Null_Handle;
   G_Edit_Wav_Min   : HWND_T := Null_Handle;
   G_Btn_Conv_One   : HWND_T := Null_Handle;
   G_Btn_Conv_Here  : HWND_T := Null_Handle;
   G_Btn_Conv_All   : HWND_T := Null_Handle;
   G_Btn_Wav_One    : HWND_T := Null_Handle;
   G_Btn_Wav_Here   : HWND_T := Null_Handle;
   G_Btn_Wav_All    : HWND_T := Null_Handle;
   G_Btn_Open_Gna   : HWND_T := Null_Handle;
   G_Lbl_Status     : HWND_T := Null_Handle;

   type Export_Format is (Fmt_Gnaural, Fmt_Wav);

   G_Files          : File_Vectors.Vector;
   G_Presets        : Preset_Ref_Vectors.Vector;
   G_Preset_Ptr     : Preset_Access := null;
   G_Schedule_Ptr   : Schedule_Access := null;

   G_Last_Output    : Unbounded_String := Null_Unbounded_String;

   function Trim (S : String) return String is
     (Ada.Strings.Fixed.Trim (S, Ada.Strings.Both));

   function Pad2 (N : Positive) return String is
      S : constant String := Trim (Positive'Image (N));
   begin
      return (if N < 10 then "0" & S else S);
   end Pad2;

   function Format_Duration (Ms : Duration_Ms_T) return String is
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

   function Extract_C_String (Buf : char_array; Start : size_t := 0) return String is
      Len : Natural := 0;
   begin
      for I in Start .. Buf'Last loop
         exit when Buf (I) = nul;
         Len := Len + 1;
      end loop;
      declare
         Res : String (1 .. Len);
      begin
         for I in 1 .. Len loop
            Res (I) := To_Ada (Buf (Start + size_t (I - 1)));
         end loop;
         return Res;
      end;
   end Extract_C_String;

   procedure Set_Status (Text : String) is
      Dummy : BOOL;
   begin
      Dummy := SetWindowTextA (G_Lbl_Status, To_C (Text));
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
         elsif S (I) = Character'Val (13) or else S (I) = Character'Val (10)
           or else (Character'Pos (S (I)) >= 32 and then Character'Pos (S (I)) <= 126)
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
         if To_String (F.Path) = Path then
            return True;
         end if;
      end loop;
      return False;
   end Has_Loaded_Path;

   procedure Refresh_Controls_State is
      Has_Presets : constant Boolean := not G_Presets.Is_Empty;
      Num_Files   : constant Natural := Natural (G_Files.Length);
      Num_Presets : constant Natural := Natural (G_Presets.Length);
      Dummy_B     : BOOL;
   begin
      Dummy_B := EnableWindow (G_Btn_Conv_Here, (if Has_Presets then 1 else 0));
      Dummy_B := EnableWindow (G_Btn_Conv_One, (if Has_Presets then 1 else 0));
      Dummy_B := EnableWindow (G_Btn_Conv_All, (if Has_Presets then 1 else 0));
      Dummy_B := EnableWindow (G_Btn_Wav_Here, (if Has_Presets then 1 else 0));
      Dummy_B := EnableWindow (G_Btn_Wav_One, (if Has_Presets then 1 else 0));
      Dummy_B := EnableWindow (G_Btn_Wav_All, (if Has_Presets then 1 else 0));
      Dummy_B := EnableWindow (G_Btn_Clear, (if Num_Files > 0 then 1 else 0));

      if Num_Files = 0 then
         Dummy_B := SetWindowTextA (G_Edit_Input, To_C (""));
      elsif Num_Files = 1 then
         Dummy_B := SetWindowTextA (G_Edit_Input, To_C (To_String (G_Files (1).Path)));
      else
         Dummy_B := SetWindowTextA
           (G_Edit_Input,
            To_C (Trim (Natural'Image (Num_Files)) & " BWG files loaded ("
                  & Trim (Natural'Image (Num_Presets)) & " presets total)"));
      end if;
   end Refresh_Controls_State;

   procedure Update_Selected_Preset_Details is
      Sel      : LRESULT;
      Ref      : Preset_Ref;
      Next_Off : Natural;
      P_Status : Parse_Status;
      Dummy    : BOOL;
      CRLF     : constant String := Character'Val (13) & Character'Val (10);
   begin
      if G_Presets.Is_Empty then
         Dummy := SetWindowTextA (G_Edit_Desc, To_C (""));
         return;
      end if;

      Sel := SendMessageA (G_List_Presets, LB_GETCURSEL, 0, 0);
      if Sel < 0 or else Natural (Sel) >= Natural (G_Presets.Length) then
         Dummy := SetWindowTextA (G_Edit_Desc, To_C (""));
         return;
      end if;

      Ref := G_Presets (Positive (Sel + 1));
      declare
         LF_Rec : Loaded_File renames G_Files (Ref.File_Idx);
      begin
         if LF_Rec.Bytes = null then
            Dummy := SetWindowTextA (G_Edit_Desc, To_C (""));
            return;
         end if;

         Parse_Preset
           (LF_Rec.Bytes.all, LF_Rec.Header,
            LF_Rec.Catalog.Items (Ref.Preset_Idx).Offset,
            G_Preset_Ptr.all, Next_Off, P_Status);

         if P_Status /= Status_Ok then
            Dummy := SetWindowTextA
              (G_Edit_Desc, To_C ("Parse error: " & Parse_Status'Image (P_Status)));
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
               Dummy := SetWindowTextA (G_Edit_Desc, To_C (Info));
            end;
         end;
      end;
   end Update_Selected_Preset_Details;

   procedure Clear_All_Files is
      Dummy_L : LRESULT;
      Dummy_B : BOOL;
   begin
      for I in 1 .. Natural (G_Files.Length) loop
         declare
            Ptr : Byte_Array_Access := G_Files (I).Bytes;
         begin
            Free_Bytes (Ptr);
         end;
      end loop;
      G_Files.Clear;
      G_Presets.Clear;
      Dummy_L := SendMessageA (G_List_Presets, LB_RESETCONTENT, 0, 0);
      Dummy_B := SetWindowTextA (G_Edit_Desc, To_C (""));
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
            C_Label    : char_array := To_C (Label_Str);
         begin
            Dummy_L := SendMessageA
              (G_List_Presets, LB_ADDSTRING, 0, To_LPARAM (C_Label'Address));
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
            Search : Search_Type;
            Item   : Directory_Entry_Type;
         begin
            Start_Search (Search, Path, "", [Ordinary_File => True, others => False]);
            while More_Entries (Search) loop
               Get_Next_Entry (Search, Item);
               declare
                  Full : constant String := Full_Name (Item);
                  F_Ignored : Natural := 0;
               begin
                  --  Try loading each file in the folder; silently ignore non-BWG files
                  Add_Single_Bwg_File
                    (Full, Added_Files, Added_Presets, F_Ignored, Skipped_Dups);
               end;
            end loop;
            End_Search (Search);
         exception
            when others =>
               null;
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
      Dummy_B : BOOL;
   begin
      Refresh_Controls_State;

      if not G_Presets.Is_Empty then
         Sel := SendMessageA (G_List_Presets, LB_GETCURSEL, 0, 0);
         if Sel < 0 then
            Dummy_L := SendMessageA (G_List_Presets, LB_SETCURSEL, 0, 0);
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
         Dummy_B := MessageBoxA
           (G_Main_Hwnd,
            To_C ("None of the selected files were valid BrainWave Generator (.bwg) files."),
            To_C ("BWG to Gnaural"), MB_OK or MB_ICONERROR);
      else
         Set_Status ("No valid .bwg files found.");
      end if;
   end Finalize_Add_Batch;

   function Is_Normalize_Checked return Boolean is
      Res : constant LRESULT := SendMessageA (G_Chk_Norm, BM_GETCHECK, 0, 0);
   begin
      return Res = LRESULT (BST_CHECKED);
   end Is_Normalize_Checked;

   function Get_Wav_Max_Seconds return Natural is
      Buf  : char_array (0 .. 31) := [others => nul];
      Len  : constant Interfaces.C.int := GetWindowTextA (G_Edit_Wav_Min, Buf'Address, 32);
      Mins : Natural;
   begin
      if Len <= 0 then
         return 0;
      end if;
      declare
         Txt : constant String := Trim (Extract_C_String (Buf));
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

   function Has_Wav_Extension (Path : String) return Boolean is
      Lower : constant String := Ada.Characters.Handling.To_Lower (Path);
   begin
      return Lower'Length >= 4
        and then Lower (Lower'Last - 3 .. Lower'Last) = ".wav";
   end Has_Wav_Extension;

   procedure Convert_One_Preset_To_File
     (Preset   : Bwg_Preset;
      Out_Path : String;
      Fmt      : Export_Format;
      Norm     : Boolean;
      Max_Sec  : Natural;
      Detail   : out Unbounded_String;
      Err_Text : out Unbounded_String;
      Ok       : out Boolean)
   is
      C_Status : Convert_Status;
      W_Plan   : Wav_Render_Plan;
      Write_Ok : Boolean;
   begin
      Detail   := Null_Unbounded_String;
      Err_Text := Null_Unbounded_String;
      Ok       := False;

      if Fmt = Fmt_Gnaural then
         Convert_Preset (Preset, Norm, G_Schedule_Ptr.all, C_Status);
         if C_Status /= Convert_Ok then
            Err_Text := To_Unbounded_String ("Conversion error: " & Convert_Status'Image (C_Status));
            return;
         end if;
         Write_Gnaural_File (Out_Path, G_Schedule_Ptr.all, Write_Ok);
         if not Write_Ok then
            Err_Text := To_Unbounded_String ("Failed to write output file.");
            return;
         end if;
         Detail := To_Unbounded_String
           (Trim (Natural'Image (G_Schedule_Ptr.Voice_Count)) & " voices, "
            & Trim (Natural'Image (G_Schedule_Ptr.Total_Entry_Count)) & " entries");
         Ok := True;
      else
         Write_Wav_File (Out_Path, Preset, Norm, Max_Sec, W_Plan, Write_Ok);
         if W_Plan.Status /= Wav_Ok then
            Err_Text := To_Unbounded_String ("WAV error: " & Wav_Status'Image (W_Plan.Status));
            return;
         end if;
         if not Write_Ok then
            Err_Text := To_Unbounded_String ("Failed to write WAV file.");
            return;
         end if;
         declare
            Sec : constant I64 := W_Plan.Total_Frames / Sample_Rate_Hz;
         begin
            Detail := To_Unbounded_String
              ("44.1kHz stereo WAV, " & Trim (I64'Image (Sec)) & "s");
         end;
         Ok := True;
      end if;
   end Convert_One_Preset_To_File;

   procedure Remember_Output (Path : String) is
      Dummy_B : BOOL;
   begin
      G_Last_Output := To_Unbounded_String (Path);
      Dummy_B := EnableWindow (G_Btn_Open_Gna, 1);
   end Remember_Output;

   procedure Do_Browse_Open is
      --  64 KiB buffer for selecting many .bwg files at once
      type Big_Char_Array_Access is access char_array;
      procedure Free_Chars is new Ada.Unchecked_Deallocation (char_array, Big_Char_Array_Access);

      Buf_Len  : constant size_t := 65_536;
      File_Buf : Big_Char_Array_Access := new char_array (0 .. Buf_Len - 1);
      Filter   : constant char_array :=
        To_C ("BrainWave Generator Files (*.bwg)" & Character'Val (0)
              & "*.bwg;*bwg" & Character'Val (0)
              & "All Files (*.*)" & Character'Val (0)
              & "*.*" & Character'Val (0));
      Title    : constant char_array :=
        To_C ("Add BrainWave Generator (.bwg) file(s) - hold Ctrl/Shift for multiple");
      Ofn      : aliased OPENFILENAMEA;

      Added_Files   : Natural := 0;
      Added_Presets : Natural := 0;
      Failed_Files  : Natural := 0;
      Skipped_Dups  : Natural := 0;
   begin
      File_Buf.all := [others => nul];

      Ofn.LStructSize := OPENFILENAMEA'Size / 8;
      Ofn.HwndOwner   := G_Main_Hwnd;
      Ofn.LpstrFilter := Filter'Address;
      Ofn.LpstrFile   := File_Buf (0)'Address;
      Ofn.NMaxFile    := DWORD (Buf_Len);
      Ofn.LpstrTitle  := Title'Address;
      Ofn.Flags       := OFN_FILEMUSTEXIST
                         or OFN_PATHMUSTEXIST
                         or OFN_NOCHANGEDIR
                         or OFN_ALLOWMULTISELECT
                         or OFN_EXPLORER;

      if GetOpenFileNameA (Ofn'Access) /= 0 then
         declare
            First_Str : constant String := Extract_C_String (File_Buf.all, 0);
            Next_Pos  : size_t := size_t (First_Str'Length) + 1;
         begin
            if Next_Pos >= Buf_Len or else File_Buf (Next_Pos) = nul then
               --  Single file selected: First_Str is the full path
               Add_Path_Or_Directory
                 (First_Str, Added_Files, Added_Presets, Failed_Files, Skipped_Dups);
            else
               --  Multiple files selected: First_Str is directory, followed by NUL-separated names
               while Next_Pos < Buf_Len and then File_Buf (Next_Pos) /= nul loop
                  declare
                     Name : constant String := Extract_C_String (File_Buf.all, Next_Pos);
                     Full : constant String :=
                       Ada.Directories.Compose (First_Str, Name);
                  begin
                     Add_Path_Or_Directory
                       (Full, Added_Files, Added_Presets, Failed_Files, Skipped_Dups);
                     Next_Pos := Next_Pos + size_t (Name'Length) + 1;
                  end;
               end loop;
            end if;
         end;

         Finalize_Add_Batch (Added_Files, Added_Presets, Failed_Files, Skipped_Dups);
      end if;

      Free_Chars (File_Buf);
   end Do_Browse_Open;

   procedure Do_Convert_Selected (Fmt : Export_Format) is
      Sel      : LRESULT;
      Ref      : Preset_Ref;
      Next_Off : Natural;
      P_Status : Parse_Status;
      Safe     : Bounded_Name;
      File_Buf : char_array (0 .. 1023) := [others => nul];
      Gna_Filt : constant char_array :=
        To_C ("Gnaural Schedule (*.gnaural)" & Character'Val (0)
              & "*.gnaural" & Character'Val (0)
              & "All Files (*.*)" & Character'Val (0)
              & "*.*" & Character'Val (0));
      Wav_Filt : constant char_array :=
        To_C ("WAVE Audio (*.wav)" & Character'Val (0)
              & "*.wav" & Character'Val (0)
              & "All Files (*.*)" & Character'Val (0)
              & "*.*" & Character'Val (0));
      Ext_Str  : constant String := (if Fmt = Fmt_Wav then "wav" else "gnaural");
      Def_Ext  : constant char_array := To_C (Ext_Str);
      Title    : constant char_array :=
        To_C ((if Fmt = Fmt_Wav then "Save WAV Audio" else "Save Gnaural Schedule"));
      Ofn      : aliased OPENFILENAMEA;
      Detail   : Unbounded_String;
      Err_Msg  : Unbounded_String;
      Ok       : Boolean;
      Dummy_B  : BOOL;
   begin
      if G_Presets.Is_Empty then
         return;
      end if;

      Sel := SendMessageA (G_List_Presets, LB_GETCURSEL, 0, 0);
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

         Parse_Preset
           (LF_Rec.Bytes.all, LF_Rec.Header,
            LF_Rec.Catalog.Items (Ref.Preset_Idx).Offset,
            G_Preset_Ptr.all, Next_Off, P_Status);
         if P_Status /= Status_Ok then
            Set_Status ("Parse error: " & Parse_Status'Image (P_Status));
            return;
         end if;
      end;

      Sanitize_Filename (G_Preset_Ptr.Name, Safe);
      declare
         Def_Name : constant String := Safe.Data (1 .. Safe.Len) & "." & Ext_Str;
      begin
         for I in Def_Name'Range loop
            File_Buf (size_t (I - Def_Name'First)) := To_C (Def_Name (I));
         end loop;
      end;

      Ofn.LStructSize := OPENFILENAMEA'Size / 8;
      Ofn.HwndOwner   := G_Main_Hwnd;
      Ofn.LpstrFilter := (if Fmt = Fmt_Wav then Wav_Filt'Address else Gna_Filt'Address);
      Ofn.LpstrFile   := File_Buf'Address;
      Ofn.NMaxFile    := 1024;
      Ofn.LpstrTitle  := Title'Address;
      Ofn.LpstrDefExt := Def_Ext'Address;
      Ofn.Flags       := OFN_OVERWRITEPROMPT or OFN_PATHMUSTEXIST or OFN_NOCHANGEDIR;

      if GetSaveFileNameA (Ofn'Access) = 0 then
         return;
      end if;

      declare
         Out_Path : constant String := Extract_C_String (File_Buf);
         Use_Fmt  : constant Export_Format :=
           (if Has_Wav_Extension (Out_Path) then Fmt_Wav else Fmt);
      begin
         Set_Status ("Converting to " & (if Use_Fmt = Fmt_Wav then "WAV..." else "Gnaural..."));
         Convert_One_Preset_To_File
           (Preset   => G_Preset_Ptr.all,
            Out_Path => Out_Path,
            Fmt      => Use_Fmt,
            Norm     => Is_Normalize_Checked,
            Max_Sec  => Get_Wav_Max_Seconds,
            Detail   => Detail,
            Err_Text => Err_Msg,
            Ok       => Ok);

         if Ok then
            Remember_Output (Out_Path);
            Set_Status ("Saved: " & Out_Path & " (" & To_String (Detail) & ")");
         else
            Set_Status ("Error: " & To_String (Err_Msg));
            Dummy_B := MessageBoxA
              (G_Main_Hwnd,
               To_C (To_String (Err_Msg) & Character'Val (10) & Out_Path),
               To_C ("BWG Converter"), MB_OK or MB_ICONERROR);
         end if;
      end;
   end Do_Convert_Selected;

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

   procedure Do_Convert_All_In_Place (Fmt : Export_Format) is
      Converted : Natural := 0;
      Total_P   : constant Natural := Natural (G_Presets.Length);
      Next_Off  : Natural;
      P_Status  : Parse_Status;
      Safe      : Bounded_Name;
      Dummy_B   : BOOL;
      Norm      : constant Boolean := Is_Normalize_Checked;
      Max_Sec   : constant Natural := Get_Wav_Max_Seconds;
      Ext_Str   : constant String := (if Fmt = Fmt_Wav then "wav" else "gnaural");
      Sub_Sfx   : constant String := (if Fmt = Fmt_Wav then "_wav" else "_gnaural");
      First_Out : Unbounded_String := Null_Unbounded_String;
      Detail    : Unbounded_String;
      Err_Msg   : Unbounded_String;
      Ok        : Boolean;
   begin
      if Total_P = 0 then
         return;
      end if;

      Set_Status ("Batch converting to ." & Ext_Str & "...");

      for F_Idx in 1 .. Natural (G_Files.Length) loop
         declare
            LF_Rec     : Loaded_File renames G_Files (F_Idx);
            Src_Path   : constant String := To_String (LF_Rec.Path);
            Src_Dir    : constant String := Ada.Directories.Containing_Directory (Src_Path);
            Multi      : constant Boolean := LF_Rec.Catalog.Count > 1;
            Target_Dir : constant String :=
              (if Multi then
                 Ada.Directories.Compose (Src_Dir, Strip_Extension (Src_Path) & Sub_Sfx)
               else
                 Src_Dir);
         begin
            if LF_Rec.Bytes /= null then
               if Multi and then not Ada.Directories.Exists (Target_Dir) then
                  Ada.Directories.Create_Path (Target_Dir);
               end if;

               for P_Idx in 1 .. LF_Rec.Catalog.Count loop
                  Parse_Preset
                    (LF_Rec.Bytes.all, LF_Rec.Header,
                     LF_Rec.Catalog.Items (P_Idx).Offset,
                     G_Preset_Ptr.all, Next_Off, P_Status);
                  if P_Status = Status_Ok then
                     Sanitize_Filename (G_Preset_Ptr.Name, Safe);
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
                        Convert_One_Preset_To_File
                          (G_Preset_Ptr.all, File_Path, Fmt, Norm, Max_Sec,
                           Detail, Err_Msg, Ok);
                        if Ok then
                           Converted := Converted + 1;
                           if Length (First_Out) = 0 then
                              First_Out := To_Unbounded_String (File_Path);
                           end if;
                        end if;
                     end;
                  end if;
               end loop;
            end if;
         end;
      end loop;

      if Length (First_Out) > 0 then
         Remember_Output (To_String (First_Out));
      end if;

      Set_Status ("Converted " & Trim (Natural'Image (Converted))
                  & " / " & Trim (Natural'Image (Total_P))
                  & " preset(s) to ." & Ext_Str & " next to source .bwg file(s).");
      Dummy_B := MessageBoxA
        (G_Main_Hwnd,
         To_C ("Converted " & Trim (Natural'Image (Converted))
               & " of " & Trim (Natural'Image (Total_P))
               & " preset(s) to ." & Ext_Str & " alongside their source .bwg file(s)."
               & (if Length (First_Out) > 0 then
                    Character'Val (10) & Character'Val (10)
                    & "First output: " & To_String (First_Out)
                  else "")),
         To_C ("BWG Converter"), MB_OK or MB_ICONINFO);
   end Do_Convert_All_In_Place;

   procedure Do_Convert_All (Fmt : Export_Format) is
      Disp_Buf  : char_array (0 .. 1023) := [others => nul];
      Path_Buf  : char_array (0 .. 1023) := [others => nul];
      Ext_Str   : constant String := (if Fmt = Fmt_Wav then "wav" else "gnaural");
      Title     : constant char_array :=
        To_C ("Select output folder for all converted ." & Ext_Str & " files");
      Bi        : aliased BROWSEINFOA;
      Pidl      : System.Address;
      Converted : Natural := 0;
      Total_P   : constant Natural := Natural (G_Presets.Length);
      Next_Off  : Natural;
      P_Status  : Parse_Status;
      Safe      : Bounded_Name;
      Dummy_B   : BOOL;
   begin
      if Total_P = 0 then
         return;
      end if;

      Bi.HwndOwner      := G_Main_Hwnd;
      Bi.PszDisplayName := Disp_Buf'Address;
      Bi.LpszTitle      := Title'Address;
      Bi.UlFlags        := BIF_RETURNONLYFSDIRS or BIF_NEWDIALOGSTYLE;

      Pidl := SHBrowseForFolderA (Bi'Access);
      if Pidl = Null_Handle then
         return;
      end if;

      if SHGetPathFromIDListA (Pidl, Path_Buf'Address) = 0 then
         CoTaskMemFree (Pidl);
         return;
      end if;
      CoTaskMemFree (Pidl);

      Set_Status ("Batch converting to ." & Ext_Str & "...");

      declare
         Out_Dir   : constant String := Extract_C_String (Path_Buf);
         Norm      : constant Boolean := Is_Normalize_Checked;
         Max_Sec   : constant Natural := Get_Wav_Max_Seconds;
         First_Out : Unbounded_String := Null_Unbounded_String;
         Detail    : Unbounded_String;
         Err_Msg   : Unbounded_String;
         Ok        : Boolean;
      begin
         for I in 1 .. Total_P loop
            declare
               Ref    : constant Preset_Ref := G_Presets (I);
               LF_Rec : Loaded_File renames G_Files (Ref.File_Idx);
            begin
               if LF_Rec.Bytes /= null then
                  Parse_Preset
                    (LF_Rec.Bytes.all, LF_Rec.Header,
                     LF_Rec.Catalog.Items (Ref.Preset_Idx).Offset,
                     G_Preset_Ptr.all, Next_Off, P_Status);
                  if P_Status = Status_Ok then
                     Sanitize_Filename (G_Preset_Ptr.Name, Safe);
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
                        Convert_One_Preset_To_File
                          (G_Preset_Ptr.all, File_Path, Fmt, Norm, Max_Sec,
                           Detail, Err_Msg, Ok);
                        if Ok then
                           Converted := Converted + 1;
                           if Length (First_Out) = 0 then
                              First_Out := To_Unbounded_String (File_Path);
                           end if;
                        end if;
                     end;
                  end if;
               end if;
            end;
         end loop;

         if Length (First_Out) > 0 then
            Remember_Output (To_String (First_Out));
         end if;

         Set_Status ("Converted " & Trim (Natural'Image (Converted))
                     & " / " & Trim (Natural'Image (Total_P))
                     & " presets (." & Ext_Str & ") into " & Out_Dir);
         Dummy_B := MessageBoxA
           (G_Main_Hwnd,
            To_C ("Converted " & Trim (Natural'Image (Converted))
                  & " of " & Trim (Natural'Image (Total_P))
                  & " presets (." & Ext_Str & ") to:" & Character'Val (10) & Out_Dir),
            To_C ("BWG Converter"), MB_OK or MB_ICONINFO);
      end;
   end Do_Convert_All;

   procedure Do_Open_In_Gnaural is
      Gnaural_Exe : constant String := "C:\Program Files (x86)\Gnaural\gnaural.exe";
      Dummy_H     : HINSTANCE;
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
            Dummy_H := ShellExecuteA
              (G_Main_Hwnd, To_C ("open"), To_C (Gnaural_Exe),
               To_C ("""" & Target & """"), Null_Handle, SW_SHOW);
         else
            Dummy_H := ShellExecuteA
              (G_Main_Hwnd, To_C ("open"), To_C (Target),
               To_C (""), Null_Handle, SW_SHOW);
         end if;
      end;
   end Do_Open_In_Gnaural;

   procedure Apply_Font (Ctrl : HWND_T) is
      Dummy : LRESULT;
   begin
      if G_Font /= Null_Handle and then Ctrl /= Null_Handle then
         Dummy := SendMessageA (Ctrl, WM_SETFONT, To_WPARAM (G_Font), 1);
      end if;
   end Apply_Font;

   function Make_Child
     (ExStyle    : DWORD;
      Class_Name : String;
      Caption    : String;
      Style      : DWORD;
      X, Y, W, H : Interfaces.C.int;
      Parent     : HWND_T;
      Id         : Unsigned_64) return HWND_T
   is
      Ctrl : constant HWND_T :=
        CreateWindowExA
          (ExStyle, To_C (Class_Name), To_C (Caption),
           WS_CHILD or WS_VISIBLE or Style,
           X, Y, W, H, Parent, To_HMENU (Id), G_Inst, Null_Handle);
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
   begin
      case Msg is
         when WM_CREATE =>
            G_Main_Hwnd := Hwnd;
            G_Font := CreateFontA
              (-13, 0, 0, 0, 400, 0, 0, 0, 1, 0, 0, 5, 0, To_C ("Segoe UI"));

            Dummy_H := Make_Child
              (0, "STATIC", "BrainWave Generator files (.bwg) - select multiple or drag && drop files/folders here:",
               0, 16, 14, 590, 20, Hwnd, 200);

            G_Edit_Input := Make_Child
              (WS_EX_CLIENTEDGE, "EDIT", "",
               ES_READONLY or ES_AUTOHSCROLL,
               16, 36, 404, 26, Hwnd, ID_EDIT_INPUT);

            Dummy_H := Make_Child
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
            Dummy_L := SendMessageA (G_Chk_Norm, BM_SETCHECK, BST_CHECKED, 0);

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

            G_Lbl_Status := Make_Child
              (0, "STATIC", "Click 'Add Files...' or drag && drop one or more .bwg files (or a folder).",
               0, 16, 516, 590, 22, Hwnd, ID_LBL_STATUS);

            Dummy_B := EnableWindow (G_Btn_Clear, 0);
            Dummy_B := EnableWindow (G_Btn_Conv_Here, 0);
            Dummy_B := EnableWindow (G_Btn_Conv_One, 0);
            Dummy_B := EnableWindow (G_Btn_Conv_All, 0);
            Dummy_B := EnableWindow (G_Btn_Wav_Here, 0);
            Dummy_B := EnableWindow (G_Btn_Wav_One, 0);
            Dummy_B := EnableWindow (G_Btn_Wav_All, 0);
            Dummy_B := EnableWindow (G_Btn_Open_Gna, 0);
            return 0;

         when WM_COMMAND =>
            declare
               Ctrl_Id : constant Unsigned_32 := Unsigned_32 (Wp and 16#FFFF#);
               Code    : constant Unsigned_32 := Unsigned_32 (Shift_Right (Wp, 16) and 16#FFFF#);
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
                  when others =>
                     null;
               end case;
            end;
            return 0;

         when WM_DROPFILES =>
            declare
               Drop          : constant HDROP := To_HDROP (Wp);
               Count         : constant UINT :=
                 DragQueryFileA (Drop, 16#FFFF_FFFF#, Null_Handle, 0);
               Added_Files   : Natural := 0;
               Added_Presets : Natural := 0;
               Failed_Files  : Natural := 0;
               Skipped_Dups  : Natural := 0;
            begin
               if Count > 0 then
                  for I in 0 .. Count - 1 loop
                     declare
                        Buf : char_array (0 .. 1023) := [others => nul];
                        Got : constant UINT := DragQueryFileA (Drop, I, Buf'Address, 1024);
                     begin
                        if Got > 0 then
                           Add_Path_Or_Directory
                             (Extract_C_String (Buf),
                              Added_Files, Added_Presets, Failed_Files, Skipped_Dups);
                        end if;
                     end;
                  end loop;
               end if;
               DragFinish (Drop);
               Finalize_Add_Batch (Added_Files, Added_Presets, Failed_Files, Skipped_Dups);
            end;
            return 0;

         when WM_DESTROY =>
            if G_Font /= Null_Handle then
               Dummy_B := DeleteObject (G_Font);
               G_Font := Null_Handle;
            end if;
            PostQuitMessage (0);
            return 0;

         when others =>
            return DefWindowProcA (Hwnd, Msg, Wp, Lp);
      end case;
   end Window_Proc;

   Class_Name : constant String := "Bwg2GnauralGuiClass";
   C_Class    : aliased char_array := To_C (Class_Name);
   Wc         : aliased WNDCLASSEXA;
   Atom       : Unsigned_16;
   Hwnd       : HWND_T;
   Msg_Item   : aliased MSG_Struct;
   Dummy_B    : BOOL;
   Dummy_L    : LRESULT;
begin
   G_Inst         := GetModuleHandleA (Null_Handle);
   G_Preset_Ptr   := new Bwg_Preset;
   G_Schedule_Ptr := new Gnaural_Schedule;

   Wc.CbSize        := WNDCLASSEXA'Size / 8;
   Wc.LpfnWndProc   := Window_Proc'Unrestricted_Access;
   Wc.HInstance_Val := G_Inst;
   Wc.HIcon_Val     := LoadIconA (Null_Handle, IDI_APPLICATION);
   Wc.HCursor_Val   := LoadCursorA (Null_Handle, IDC_ARROW);
   Wc.HbrBackground := GetSysColorBrush (COLOR_BTNFACE);
   Wc.LpszClassName := Interfaces.C.Strings.To_Chars_Ptr (C_Class'Unchecked_Access);
   Wc.HIconSm       := Wc.HIcon_Val;

   Atom := RegisterClassExA (Wc'Access);
   if Atom = 0 then
      Free_Preset (G_Preset_Ptr);
      Free_Schedule (G_Schedule_Ptr);
      return;
   end if;

   Hwnd := CreateWindowExA
     (ExStyle    => WS_EX_ACCEPTFILES,
      ClassName  => To_C (Class_Name),
      WindowName => To_C ("BWG to Gnaural / WAV Converter"),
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

      while GetMessageA (Msg_Item'Access, Null_Handle, 0, 0) > 0 loop
         Dummy_B := TranslateMessage (Msg_Item'Access);
         Dummy_L := DispatchMessageA (Msg_Item'Access);
      end loop;
   end if;

   for I in 1 .. Natural (G_Files.Length) loop
      declare
         Ptr : Byte_Array_Access := G_Files (I).Bytes;
      begin
         Free_Bytes (Ptr);
      end;
   end loop;
   G_Files.Clear;
   G_Presets.Clear;
   Free_Preset (G_Preset_Ptr);
   Free_Schedule (G_Schedule_Ptr);
end Gui_Main;
