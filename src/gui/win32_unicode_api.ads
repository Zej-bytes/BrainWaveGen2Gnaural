pragma SPARK_Mode (Off);
pragma Detect_Blocking;

with Interfaces;
with Interfaces.C;
with System;
with System.Storage_Elements;
with Bwg_Batch_Pool; use Bwg_Batch_Pool;

package Win32_Unicode_Api is

   use Interfaces;
   use Interfaces.C;

   --  LLP64-safe Win32 handles and pointer-sized message parameters
   --  derived from Standard'Address_Size (64-bit on x64, 32-bit on x86).
   subtype HWND_T    is System.Address;
   subtype HINSTANCE is System.Address;
   subtype HICON     is System.Address;
   subtype HCURSOR   is System.Address;
   subtype HBRUSH    is System.Address;
   subtype HMENU     is System.Address;
   subtype HFONT     is System.Address;
   subtype HDROP     is System.Address;

   type WPARAM is mod 2 ** Standard'Address_Size;
   type LPARAM is range -(2 ** (Standard'Address_Size - 1))
                     ..  (2 ** (Standard'Address_Size - 1)) - 1;
   subtype LRESULT is LPARAM;

   subtype UINT  is Unsigned_32;
   subtype DWORD is Unsigned_32;
   subtype BOOL  is Interfaces.C.int;

   Null_Handle : constant System.Address := System.Null_Address;

   --  Window messages & custom app message
   WM_CREATE           : constant UINT := 16#0001#;
   WM_DESTROY          : constant UINT := 16#0002#;
   WM_CLOSE            : constant UINT := 16#0010#;
   WM_SETFONT          : constant UINT := 16#0030#;
   WM_COMMAND          : constant UINT := 16#0111#;
   WM_DROPFILES        : constant UINT := 16#0233#;
   WM_APP_WORKER_BATCH : constant UINT := 16#8001#;  --  WM_APP + 1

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

   BS_PUSHBUTTON     : constant DWORD  := 16#0000_0000#;
   BS_DEFPUSHBUTTON  : constant DWORD  := 16#0000_0001#;
   BS_AUTOCHECKBOX   : constant DWORD  := 16#0000_0003#;
   BM_GETCHECK       : constant UINT   := 16#00F0#;
   BM_SETCHECK       : constant UINT   := 16#00F1#;
   BST_CHECKED       : constant WPARAM := 1;

   ES_MULTILINE      : constant DWORD := 16#0004#;
   ES_AUTOHSCROLL    : constant DWORD := 16#0080#;
   ES_READONLY       : constant DWORD := 16#0800#;
   ES_NUMBER         : constant DWORD := 16#2000#;

   LBS_NOTIFY        : constant DWORD       := 16#0001#;
   LB_ADDSTRING      : constant UINT        := 16#0180#;
   LB_RESETCONTENT   : constant UINT        := 16#0184#;
   LB_SETCURSEL      : constant UINT        := 16#0186#;
   LB_GETCURSEL      : constant UINT        := 16#0188#;
   LBN_SELCHANGE     : constant Unsigned_32 := 1;
   LBN_DBLCLK        : constant Unsigned_32 := 2;

   SW_SHOW           : constant Interfaces.C.int := 5;
   CW_USEDEFAULT     : constant Interfaces.C.int := -2_147_483_648;
   COLOR_BTNFACE     : constant Interfaces.C.int := 15;
   IDC_ARROW         : constant System.Address   := System.Storage_Elements.To_Address (32_512);
   IDI_APPLICATION   : constant System.Address   := System.Storage_Elements.To_Address (32_512);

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

   COINIT_APARTMENTTHREADED : constant DWORD := 16#0000_0002#;
   CP_UTF8                  : constant UINT  := 65_001;

   type WNDPROC is access function
     (Hwnd : HWND_T; Msg : UINT; Wp : WPARAM; Lp : LPARAM) return LRESULT
   with Convention => Stdcall;

   type WNDCLASSEXW is record
      CbSize        : UINT           := 0;
      Style         : UINT           := 0;
      LpfnWndProc   : WNDPROC        := null;
      CbClsExtra    : Interfaces.C.int := 0;
      CbWndExtra    : Interfaces.C.int := 0;
      HInstance_Val : HINSTANCE      := Null_Handle;
      HIcon_Val     : HICON          := Null_Handle;
      HCursor_Val   : HCURSOR        := Null_Handle;
      HbrBackground : HBRUSH         := Null_Handle;
      LpszMenuName  : System.Address := Null_Handle;
      LpszClassName : System.Address := Null_Handle;
      HIconSm       : HICON          := Null_Handle;
   end record
   with Convention => C;

   type POINT is record
      X : Interfaces.C.long := 0;
      Y : Interfaces.C.long := 0;
   end record
   with Convention => C;

   type MSG_Struct is record
      Hwnd     : HWND_T := Null_Handle;
      Message  : UINT   := 0;
      WParam_V : WPARAM := 0;
      LParam_V : LPARAM := 0;
      Time     : DWORD  := 0;
      Pt       : POINT;
   end record
   with Convention => C;

   type OPENFILENAMEW is record
      LStructSize       : DWORD          := 0;
      HwndOwner         : HWND_T         := Null_Handle;
      HInstance_V       : HINSTANCE      := Null_Handle;
      LpstrFilter       : System.Address := Null_Handle;
      LpstrCustomFilter : System.Address := Null_Handle;
      NMaxCustFilter    : DWORD          := 0;
      NFilterIndex      : DWORD          := 1;
      LpstrFile         : System.Address := Null_Handle;
      NMaxFile          : DWORD          := 0;
      LpstrFileTitle    : System.Address := Null_Handle;
      NMaxFileTitle     : DWORD          := 0;
      LpstrInitialDir   : System.Address := Null_Handle;
      LpstrTitle        : System.Address := Null_Handle;
      Flags             : DWORD          := 0;
      NFileOffset       : Unsigned_16    := 0;
      NFileExtension    : Unsigned_16    := 0;
      LpstrDefExt       : System.Address := Null_Handle;
      LCustData         : LPARAM         := 0;
      LpfnHook          : System.Address := Null_Handle;
      LpTemplateName    : System.Address := Null_Handle;
      PvReserved        : System.Address := Null_Handle;
      DwReserved        : DWORD          := 0;
      FlagsEx           : DWORD          := 0;
   end record
   with Convention => C;

   type BROWSEINFOW is record
      HwndOwner      : HWND_T           := Null_Handle;
      PidlRoot       : System.Address   := Null_Handle;
      PszDisplayName : System.Address   := Null_Handle;
      LpszTitle      : System.Address   := Null_Handle;
      UlFlags        : UINT             := 0;
      Lpfn           : System.Address   := Null_Handle;
      LParam_V       : LPARAM           := 0;
      IImage         : Interfaces.C.int := 0;
   end record
   with Convention => C;

   --  Win32 Unicode (*W) & COM/DPI imports
   function SetProcessDPIAware return BOOL
   with Import, Convention => Stdcall, External_Name => "SetProcessDPIAware";

   function CoInitializeEx (Reserved : System.Address; Co_Init : DWORD) return Interfaces.C.long
   with Import, Convention => Stdcall, External_Name => "CoInitializeEx";

   procedure CoUninitialize
   with Import, Convention => Stdcall, External_Name => "CoUninitialize";

   function GetModuleHandleW (Name : System.Address) return HINSTANCE
   with Import, Convention => Stdcall, External_Name => "GetModuleHandleW";

   function LoadCursorW (Hinst : HINSTANCE; Name : System.Address) return HCURSOR
   with Import, Convention => Stdcall, External_Name => "LoadCursorW";

   function LoadIconW (Hinst : HINSTANCE; Name : System.Address) return HICON
   with Import, Convention => Stdcall, External_Name => "LoadIconW";

   function GetSysColorBrush (Index : Interfaces.C.int) return HBRUSH
   with Import, Convention => Stdcall, External_Name => "GetSysColorBrush";

   function RegisterClassExW (Wc : access constant WNDCLASSEXW) return Unsigned_16
   with Import, Convention => Stdcall, External_Name => "RegisterClassExW";

   function CreateWindowExW
     (ExStyle    : DWORD;
      ClassName  : System.Address;
      WindowName : System.Address;
      Style      : DWORD;
      X, Y, W, H : Interfaces.C.int;
      Parent     : HWND_T;
      Menu       : HMENU;
      Inst       : HINSTANCE;
      Param      : System.Address) return HWND_T
   with Import, Convention => Stdcall, External_Name => "CreateWindowExW";

   function ShowWindow (Hwnd : HWND_T; Cmd : Interfaces.C.int) return BOOL
   with Import, Convention => Stdcall, External_Name => "ShowWindow";

   function UpdateWindow (Hwnd : HWND_T) return BOOL
   with Import, Convention => Stdcall, External_Name => "UpdateWindow";

   function DestroyWindow (Hwnd : HWND_T) return BOOL
   with Import, Convention => Stdcall, External_Name => "DestroyWindow";

   function GetMessageW
     (M : access MSG_Struct; H : HWND_T; Min, Max : UINT) return BOOL
   with Import, Convention => Stdcall, External_Name => "GetMessageW";

   function TranslateMessage (M : access constant MSG_Struct) return BOOL
   with Import, Convention => Stdcall, External_Name => "TranslateMessage";

   function DispatchMessageW (M : access constant MSG_Struct) return LRESULT
   with Import, Convention => Stdcall, External_Name => "DispatchMessageW";

   procedure PostQuitMessage (Code : Interfaces.C.int)
   with Import, Convention => Stdcall, External_Name => "PostQuitMessage";

   function DefWindowProcW
     (Hwnd : HWND_T; Msg : UINT; Wp : WPARAM; Lp : LPARAM) return LRESULT
   with Import, Convention => Stdcall, External_Name => "DefWindowProcW";

   function SendMessageW
     (Hwnd : HWND_T; Msg : UINT; Wp : WPARAM; Lp : LPARAM) return LRESULT
   with Import, Convention => Stdcall, External_Name => "SendMessageW";

   function PostMessageW
     (Hwnd : HWND_T; Msg : UINT; Wp : WPARAM; Lp : LPARAM) return BOOL
   with Import, Convention => Stdcall, External_Name => "PostMessageW";

   function SetWindowTextW (Hwnd : HWND_T; Text : System.Address) return BOOL
   with Import, Convention => Stdcall, External_Name => "SetWindowTextW";

   function GetWindowTextW
     (Hwnd : HWND_T; Buf : System.Address; Max_Count : Interfaces.C.int) return Interfaces.C.int
   with Import, Convention => Stdcall, External_Name => "GetWindowTextW";

   function EnableWindow (Hwnd : HWND_T; Enable : BOOL) return BOOL
   with Import, Convention => Stdcall, External_Name => "EnableWindow";

   function MessageBoxW
     (Hwnd    : HWND_T;
      Text    : System.Address;
      Caption : System.Address;
      Flags   : UINT) return Interfaces.C.int
   with Import, Convention => Stdcall, External_Name => "MessageBoxW";

   function CreateFontW
     (Height, Width, Escapement, Orientation, Weight : Interfaces.C.int;
      Italic, Underline, StrikeOut, CharSet, OutPrec, ClipPrec, Quality, Pitch : DWORD;
      Face : System.Address) return HFONT
   with Import, Convention => Stdcall, External_Name => "CreateFontW";

   function DeleteObject (Obj : System.Address) return BOOL
   with Import, Convention => Stdcall, External_Name => "DeleteObject";

   function GetOpenFileNameW (Ofn : access OPENFILENAMEW) return BOOL
   with Import, Convention => Stdcall, External_Name => "GetOpenFileNameW";

   function GetSaveFileNameW (Ofn : access OPENFILENAMEW) return BOOL
   with Import, Convention => Stdcall, External_Name => "GetSaveFileNameW";

   function SHBrowseForFolderW (Bi : access BROWSEINFOW) return System.Address
   with Import, Convention => Stdcall, External_Name => "SHBrowseForFolderW";

   function SHGetPathFromIDListW
     (Pidl : System.Address; Path : System.Address) return BOOL
   with Import, Convention => Stdcall, External_Name => "SHGetPathFromIDListW";

   procedure CoTaskMemFree (Pv : System.Address)
   with Import, Convention => Stdcall, External_Name => "CoTaskMemFree";

   function DragQueryFileW
     (Drop  : HDROP;
      Index : UINT;
      Buf   : System.Address;
      Size  : UINT) return UINT
   with Import, Convention => Stdcall, External_Name => "DragQueryFileW";

   procedure DragFinish (Drop : HDROP)
   with Import, Convention => Stdcall, External_Name => "DragFinish";

   function ShellExecuteW
     (Hwnd   : HWND_T;
      Op     : System.Address;
      File   : System.Address;
      Params : System.Address;
      Dir    : System.Address;
      Show   : Interfaces.C.int) return HINSTANCE
   with Import, Convention => Stdcall, External_Name => "ShellExecuteW";

   --  UTF-8 <-> UTF-16LE conversion helpers (via kernel32 MultiByteToWideChar / WideCharToMultiByte)
   type Wchar_Buffer is array (size_t range <>) of aliased wchar_t
   with Convention => C;

   function Utf8_To_Wide (S : String) return Wchar_Buffer;
   function Wide_To_Utf8 (Buf : Wchar_Buffer; Start : size_t := 0) return String;
   function Wide_Len_At (Buf : Wchar_Buffer; Start : size_t := 0) return size_t;

   --  Convenience Unicode wrappers
   procedure Set_Text_Utf8 (Hwnd : HWND_T; Text : String);
   procedure Show_Message_Utf8 (Hwnd : HWND_T; Text, Caption : String; Flags : UINT);
   function Add_Listbox_Utf8 (Hwnd : HWND_T; Text : String) return LRESULT;

   --  Coalesced UI notification mailbox (PostMessageW invoked strictly outside lock)
   protected type UI_Progress_Mailbox is
      procedure Push (Snap : Batch_Snapshot; Should_Notify : out Boolean);
      procedure Drain_Latest (Snap : out Batch_Snapshot; Has_Update : out Boolean);
      procedure Reset;
   private
      Latest         : Batch_Snapshot;
      Pending        : Boolean := False;
      Notify_Pending : Boolean := False;
   end UI_Progress_Mailbox;

   procedure Enqueue_And_Alert
     (Mailbox     : in out UI_Progress_Mailbox;
      Target_Hwnd : HWND_T;
      Snap        : Batch_Snapshot);

   --  Pointer / handle conversion utilities (LLP64-safe)
   function Id_To_HMENU (Id : WPARAM) return HMENU;
   function Addr_To_LPARAM (Addr : System.Address) return LPARAM;
   function Addr_To_WPARAM (Addr : System.Address) return WPARAM;
   function WPARAM_To_HDROP (Wp : WPARAM) return HDROP;

end Win32_Unicode_Api;
