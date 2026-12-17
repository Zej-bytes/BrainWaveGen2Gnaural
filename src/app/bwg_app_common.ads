pragma SPARK_Mode (Off);

with Ada.Strings.Unbounded; use Ada.Strings.Unbounded;
with Bwg_Types;             use Bwg_Types;

package Bwg_App_Common is

   Max_Worker_Pool_Size : constant := 64;

   type Export_Format is (Fmt_Gnaural, Fmt_Wav);

   protected type Cancel_Token is
      procedure Request_Cancel;
      procedure Reset;
      function Is_Cancelled return Boolean;
   private
      Cancelled : Boolean := False;
   end Cancel_Token;

   type Cancel_Token_Access is access all Cancel_Token;

   type Convert_Result is record
      Ok                 : Boolean          := False;
      Was_Cancelled      : Boolean          := False;
      Has_Unrendered_Bg  : Boolean          := False;
      Truncated_Points   : Boolean          := False;
      Detail             : Unbounded_String := Null_Unbounded_String;
      Err_Text           : Unbounded_String := Null_Unbounded_String;
   end record;

   function Trim (S : String) return String;
   function Pad2 (N : Positive) return String;
   function Format_Duration (Ms : Duration_Ms_T) return String;
   function Strip_Extension (Path : String) return String;
   function Has_Wav_Extension (Path : String) return Boolean;
   function Lower_Ascii (S : String) return String;
   function Paths_Equal_Windows (A, B : String) return Boolean;

   --  Given a candidate output path and an existing list of lowercase paths in
   --  the current batch, return a non-colliding path (appending _2, _3, ...)
   --  and record its lowercase form in Seen_Lower.
   function Deduplicate_Output_Path
     (Dir        : String;
      Base_Name  : String;
      Ext        : String;
      Seen_Lower : in out Unbounded_String) return String;

end Bwg_App_Common;
