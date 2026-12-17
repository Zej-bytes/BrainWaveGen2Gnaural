pragma SPARK_Mode (Off);

with Ada.Unchecked_Conversion;

package body Win32_Unicode_Api is
   use type System.Address;

   function MultiByteToWideChar
     (CodePage       : UINT;
      DwFlags        : DWORD;
      LpMultiByteStr : System.Address;
      CbMultiByte    : Interfaces.C.int;
      LpWideCharStr  : System.Address;
      CchWideChar    : Interfaces.C.int) return Interfaces.C.int
   with Import, Convention => Stdcall, External_Name => "MultiByteToWideChar";

   function WideCharToMultiByte
     (CodePage       : UINT;
      DwFlags        : DWORD;
      LpWideCharStr  : System.Address;
      CchWideChar    : Interfaces.C.int;
      LpMultiByteStr : System.Address;
      CbMultiByte    : Interfaces.C.int;
      LpDefaultChar  : System.Address;
      LpUsedDefault  : System.Address) return Interfaces.C.int
   with Import, Convention => Stdcall, External_Name => "WideCharToMultiByte";

   function To_HMENU_Raw is new Ada.Unchecked_Conversion (WPARAM, HMENU);
   function To_LPARAM_Raw is new Ada.Unchecked_Conversion (System.Address, LPARAM);
   function To_WPARAM_Raw is new Ada.Unchecked_Conversion (System.Address, WPARAM);
   function To_HDROP_Raw is new Ada.Unchecked_Conversion (WPARAM, HDROP);

   function Id_To_HMENU (Id : WPARAM) return HMENU is (To_HMENU_Raw (Id));
   function Addr_To_LPARAM (Addr : System.Address) return LPARAM is (To_LPARAM_Raw (Addr));
   function Addr_To_WPARAM (Addr : System.Address) return WPARAM is (To_WPARAM_Raw (Addr));
   function WPARAM_To_HDROP (Wp : WPARAM) return HDROP is (To_HDROP_Raw (Wp));

   function Utf8_To_Wide (S : String) return Wchar_Buffer is
   begin
      if S'Length = 0 then
         return [0 => wide_nul];
      end if;

      declare
         --  Preserve embedded NUL characters (needed for OPENFILENAMEW filters)
         Need : constant Interfaces.C.int :=
           MultiByteToWideChar
             (CodePage       => CP_UTF8,
              DwFlags        => 0,
              LpMultiByteStr => S (S'First)'Address,
              CbMultiByte    => Interfaces.C.int (S'Length),
              LpWideCharStr  => Null_Handle,
              CchWideChar    => 0);
      begin
         if Need <= 0 then
            --  Fallback for raw Latin-1 / CP-1252 bytes that are not valid UTF-8
            declare
               Res : Wchar_Buffer (0 .. size_t (S'Length)) := [others => wide_nul];
            begin
               for I in S'Range loop
                  Res (size_t (I - S'First)) := wchar_t'Val (Character'Pos (S (I)));
               end loop;
               return Res;
            end;
         end if;

         declare
            Res : aliased Wchar_Buffer (0 .. size_t (Need)) := [others => wide_nul];
            Got : constant Interfaces.C.int :=
              MultiByteToWideChar
                (CodePage       => CP_UTF8,
                 DwFlags        => 0,
                 LpMultiByteStr => S (S'First)'Address,
                 CbMultiByte    => Interfaces.C.int (S'Length),
                 LpWideCharStr  => Res (0)'Address,
                 CchWideChar    => Need);
            pragma Unreferenced (Got);
         begin
            Res (size_t (Need)) := wide_nul;
            return Res;
         end;
      end;
   end Utf8_To_Wide;

   function Wide_Len_At (Buf : Wchar_Buffer; Start : size_t := 0) return size_t is
      Len : size_t := 0;
   begin
      if Start > Buf'Last then
         return 0;
      end if;
      for I in Start .. Buf'Last loop
         exit when Buf (I) = wide_nul;
         Len := Len + 1;
      end loop;
      return Len;
   end Wide_Len_At;

   function Wide_To_Utf8 (Buf : Wchar_Buffer; Start : size_t := 0) return String is
      W_Len : constant size_t := Wide_Len_At (Buf, Start);
   begin
      if W_Len = 0 then
         return "";
      end if;

      declare
         Need : constant Interfaces.C.int :=
           WideCharToMultiByte
             (CodePage       => CP_UTF8,
              DwFlags        => 0,
              LpWideCharStr  => Buf (Start)'Address,
              CchWideChar    => Interfaces.C.int (W_Len),
              LpMultiByteStr => Null_Handle,
              CbMultiByte    => 0,
              LpDefaultChar  => Null_Handle,
              LpUsedDefault  => Null_Handle);
      begin
         if Need <= 0 then
            return "";
         end if;

         declare
            Out_Str : aliased String (1 .. Natural (Need)) := [others => ' '];
            Got     : constant Interfaces.C.int :=
              WideCharToMultiByte
                (CodePage       => CP_UTF8,
                 DwFlags        => 0,
                 LpWideCharStr  => Buf (Start)'Address,
                 CchWideChar    => Interfaces.C.int (W_Len),
                 LpMultiByteStr => Out_Str (1)'Address,
                 CbMultiByte    => Need,
                 LpDefaultChar  => Null_Handle,
                 LpUsedDefault  => Null_Handle);
         begin
            if Got <= 0 then
               return "";
            end if;
            return Out_Str (1 .. Natural (Got));
         end;
      end;
   end Wide_To_Utf8;

   procedure Set_Text_Utf8 (Hwnd : HWND_T; Text : String) is
      W     : aliased constant Wchar_Buffer := Utf8_To_Wide (Text);
      Dummy : BOOL;
      pragma Unreferenced (Dummy);
   begin
      Dummy := SetWindowTextW (Hwnd, W (W'First)'Address);
   end Set_Text_Utf8;

   procedure Show_Message_Utf8 (Hwnd : HWND_T; Text, Caption : String; Flags : UINT) is
      W_Txt : aliased constant Wchar_Buffer := Utf8_To_Wide (Text);
      W_Cap : aliased constant Wchar_Buffer := Utf8_To_Wide (Caption);
      Dummy : Interfaces.C.int;
      pragma Unreferenced (Dummy);
   begin
      Dummy := MessageBoxW (Hwnd, W_Txt (W_Txt'First)'Address, W_Cap (W_Cap'First)'Address, Flags);
   end Show_Message_Utf8;

   function Add_Listbox_Utf8 (Hwnd : HWND_T; Text : String) return LRESULT is
      W : aliased constant Wchar_Buffer := Utf8_To_Wide (Text);
   begin
      return SendMessageW (Hwnd, LB_ADDSTRING, 0, Addr_To_LPARAM (W (W'First)'Address));
   end Add_Listbox_Utf8;

   protected body UI_Progress_Mailbox is
      procedure Push (Snap : Batch_Snapshot; Should_Notify : out Boolean) is
      begin
         if not Pending
           or else Snap.Is_Finished
           or else Snap.Done >= Latest.Done
         then
            Latest := Snap;
         end if;
         Pending        := True;
         Should_Notify  := not Notify_Pending;
         Notify_Pending := True;
      end Push;

      procedure Drain_Latest (Snap : out Batch_Snapshot; Has_Update : out Boolean) is
      begin
         Snap           := Latest;
         Has_Update     := Pending;
         Pending        := False;
         Notify_Pending := False;
      end Drain_Latest;

      procedure Reset is
      begin
         Latest         := (others => <>);
         Pending        := False;
         Notify_Pending := False;
      end Reset;
   end UI_Progress_Mailbox;

   procedure Enqueue_And_Alert
     (Mailbox     : in out UI_Progress_Mailbox;
      Target_Hwnd : HWND_T;
      Snap        : Batch_Snapshot)
   is
      Should_Notify : Boolean := False;
      Rc            : BOOL;
      pragma Unreferenced (Rc);
   begin
      Mailbox.Push (Snap, Should_Notify);
      --  Win32 FFI invoked strictly outside the protected action
      if Should_Notify and then Target_Hwnd /= Null_Handle then
         Rc := PostMessageW (Target_Hwnd, WM_APP_WORKER_BATCH, 0, 0);
      end if;
   end Enqueue_And_Alert;

end Win32_Unicode_Api;
