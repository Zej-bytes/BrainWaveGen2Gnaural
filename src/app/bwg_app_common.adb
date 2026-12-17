pragma SPARK_Mode (Off);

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

   function Lower_Ascii (S : String) return String is
      Res : String (S'Range);
   begin
      for I in S'Range loop
         if S (I) in 'A' .. 'Z' then
            Res (I) := Character'Val (Character'Pos (S (I)) + 32);
         elsif S (I) = '/' then
            Res (I) := '\';
         else
            Res (I) := S (I);
         end if;
      end loop;
      return Res;
   end Lower_Ascii;

   function Has_Wav_Extension (Path : String) return Boolean is
      Lower : constant String := Lower_Ascii (Path);
   begin
      return Lower'Length >= 4
        and then Lower (Lower'Last - 3 .. Lower'Last) = ".wav";
   end Has_Wav_Extension;

   function Paths_Equal_Windows (A, B : String) return Boolean is
   begin
      if A'Length /= B'Length then
         return False;
      end if;
      return Lower_Ascii (A) = Lower_Ascii (B);
   end Paths_Equal_Windows;

   function Deduplicate_Output_Path
     (Dir        : String;
      Base_Name  : String;
      Ext        : String;
      Seen_Lower : in out Unbounded_String) return String
   is
      Sep : constant Character := Character'Val (10);

      function Contains_Entry (Key : String) return Boolean is
         Needle : constant String := Sep & Key & Sep;
         Hay    : constant String := To_String (Seen_Lower);
      begin
         return Ada.Strings.Fixed.Index (Hay, Needle) > 0;
      end Contains_Entry;

      procedure Record_Entry (Key : String) is
      begin
         if Length (Seen_Lower) = 0 then
            Seen_Lower := To_Unbounded_String (Sep & Key & Sep);
         else
            Append (Seen_Lower, Key & Sep);
         end if;
      end Record_Entry;

      First_Candidate : constant String :=
        (if Dir'Length > 0 then
           Ada.Directories.Compose (Containing_Directory => Dir, Name => Base_Name, Extension => Ext)
         else
           Base_Name & "." & Ext);
      First_Key : constant String := Lower_Ascii (First_Candidate);
   begin
      if not Contains_Entry (First_Key) then
         Record_Entry (First_Key);
         return First_Candidate;
      end if;

      for Suffix in 2 .. 10_000 loop
         declare
            Stem : constant String := Base_Name & "_" & Trim (Positive'Image (Suffix));
            Cand : constant String :=
              (if Dir'Length > 0 then
                 Ada.Directories.Compose (Containing_Directory => Dir, Name => Stem, Extension => Ext)
               else
                 Stem & "." & Ext);
            Key  : constant String := Lower_Ascii (Cand);
         begin
            if not Contains_Entry (Key) then
               Record_Entry (Key);
               return Cand;
            end if;
         end;
      end loop;

      return First_Candidate;
   end Deduplicate_Output_Path;

end Bwg_App_Common;
