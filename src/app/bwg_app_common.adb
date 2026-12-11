pragma SPARK_Mode (Off);

with Ada.Characters.Handling;
with Ada.Directories;
with Ada.Strings.Fixed;
with Interfaces;

package body Bwg_App_Common is

   protected body Cancel_Token is
      procedure Request_Cancel is
      begin
         Cancelled := True;
      end Request_Cancel;

      procedure Reset is
      begin
         Cancelled := False;
      end Reset;

      function Is_Cancelled return Boolean is
      begin
         return Cancelled;
      end Is_Cancelled;
   end Cancel_Token;

   function Trim (S : String) return String is
   begin
      return Ada.Strings.Fixed.Trim (S, Ada.Strings.Both);
   end Trim;

   function Pad2 (N : Positive) return String is
      S : constant String := Trim (Positive'Image (N));
   begin
      if N < 10 then
         return "0" & S;
      else
         return S;
      end if;
   end Pad2;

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

   function Has_Wav_Extension (Path : String) return Boolean is
      Lower : constant String := Ada.Characters.Handling.To_Lower (Path);
   begin
      return Lower'Length >= 4
        and then Lower (Lower'Last - 3 .. Lower'Last) = ".wav";
   end Has_Wav_Extension;

   function Paths_Equal_Windows (A, B : String) return Boolean is
   begin
      if A'Length /= B'Length then
         return False;
      end if;
      return Ada.Characters.Handling.To_Lower (A) = Ada.Characters.Handling.To_Lower (B);
   end Paths_Equal_Windows;

end Bwg_App_Common;
