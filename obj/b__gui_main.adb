pragma Warnings (Off);
pragma Ada_95;
pragma Source_File_Name (ada_main, Spec_File_Name => "b__gui_main.ads");
pragma Source_File_Name (ada_main, Body_File_Name => "b__gui_main.adb");
pragma Suppress (Overflow_Check);

with System.Restrictions;
with Ada.Exceptions;

package body ada_main is

   E067 : Short_Integer; pragma Import (Ada, E067, "system__os_lib_E");
   E014 : Short_Integer; pragma Import (Ada, E014, "ada__exceptions_E");
   E010 : Short_Integer; pragma Import (Ada, E010, "system__soft_links_E");
   E008 : Short_Integer; pragma Import (Ada, E008, "system__exception_table_E");
   E005 : Short_Integer; pragma Import (Ada, E005, "ada__containers_E");
   E063 : Short_Integer; pragma Import (Ada, E063, "ada__io_exceptions_E");
   E047 : Short_Integer; pragma Import (Ada, E047, "ada__strings_E");
   E049 : Short_Integer; pragma Import (Ada, E049, "ada__strings__maps_E");
   E053 : Short_Integer; pragma Import (Ada, E053, "ada__strings__maps__constants_E");
   E034 : Short_Integer; pragma Import (Ada, E034, "interfaces__c_E");
   E017 : Short_Integer; pragma Import (Ada, E017, "system__exceptions_E");
   E080 : Short_Integer; pragma Import (Ada, E080, "system__object_reader_E");
   E042 : Short_Integer; pragma Import (Ada, E042, "system__dwarf_lines_E");
   E097 : Short_Integer; pragma Import (Ada, E097, "system__soft_links__initialize_E");
   E029 : Short_Integer; pragma Import (Ada, E029, "system__traceback__symbolic_E");
   E222 : Short_Integer; pragma Import (Ada, E222, "ada__assertions_E");
   E108 : Short_Integer; pragma Import (Ada, E108, "ada__strings__utf_encoding_E");
   E116 : Short_Integer; pragma Import (Ada, E116, "ada__tags_E");
   E106 : Short_Integer; pragma Import (Ada, E106, "ada__strings__text_buffers_E");
   E191 : Short_Integer; pragma Import (Ada, E191, "interfaces__c__strings_E");
   E104 : Short_Integer; pragma Import (Ada, E104, "ada__streams_E");
   E174 : Short_Integer; pragma Import (Ada, E174, "system__file_control_block_E");
   E126 : Short_Integer; pragma Import (Ada, E126, "system__finalization_root_E");
   E102 : Short_Integer; pragma Import (Ada, E102, "ada__finalization_E");
   E171 : Short_Integer; pragma Import (Ada, E171, "system__file_io_E");
   E254 : Short_Integer; pragma Import (Ada, E254, "ada__streams__stream_io_E");
   E178 : Short_Integer; pragma Import (Ada, E178, "system__storage_pools_E");
   E224 : Short_Integer; pragma Import (Ada, E224, "system__storage_pools__subpools_E");
   E156 : Short_Integer; pragma Import (Ada, E156, "ada__strings__unbounded_E");
   E201 : Short_Integer; pragma Import (Ada, E201, "system__task_info_E");
   E132 : Short_Integer; pragma Import (Ada, E132, "ada__calendar_E");
   E216 : Short_Integer; pragma Import (Ada, E216, "ada__calendar__delays_E");
   E143 : Short_Integer; pragma Import (Ada, E143, "ada__calendar__time_zones_E");
   E250 : Short_Integer; pragma Import (Ada, E250, "ada__real_time_E");
   E266 : Short_Integer; pragma Import (Ada, E266, "system__pool_global_E");
   E176 : Short_Integer; pragma Import (Ada, E176, "system__regexp_E");
   E130 : Short_Integer; pragma Import (Ada, E130, "ada__directories_E");
   E232 : Short_Integer; pragma Import (Ada, E232, "system__tasking__initialization_E");
   E183 : Short_Integer; pragma Import (Ada, E183, "system__tasking__protected_objects_E");
   E228 : Short_Integer; pragma Import (Ada, E228, "system__tasking__protected_objects__entries_E");
   E240 : Short_Integer; pragma Import (Ada, E240, "system__tasking__queuing_E");
   E246 : Short_Integer; pragma Import (Ada, E246, "system__tasking__stages_E");
   E180 : Short_Integer; pragma Import (Ada, E180, "bwg_app_common_E");
   E260 : Short_Integer; pragma Import (Ada, E260, "bwg_curve_math_E");
   E218 : Short_Integer; pragma Import (Ada, E218, "bwg_parser_E");
   E264 : Short_Integer; pragma Import (Ada, E264, "bwg_wav_synth_E");
   E258 : Short_Integer; pragma Import (Ada, E258, "gnaural_converter_E");
   E262 : Short_Integer; pragma Import (Ada, E262, "gnaural_xml_E");
   E252 : Short_Integer; pragma Import (Ada, E252, "bwg_file_io_E");
   E214 : Short_Integer; pragma Import (Ada, E214, "bwg_batch_pool_E");
   E272 : Short_Integer; pragma Import (Ada, E272, "win32_unicode_api_E");

   Sec_Default_Sized_Stacks : array (1 .. 1) of aliased System.Secondary_Stack.SS_Stack (System.Parameters.Runtime_Default_Sec_Stack_Size);

   Local_Priority_Specific_Dispatching : constant String := "";
   Local_Interrupt_States : constant String := "";

   Is_Elaborated : Boolean := False;

   procedure finalize_library is
   begin
      declare
         procedure F1;
         pragma Import (Ada, F1, "bwg_batch_pool__finalize_body");
      begin
         E214 := E214 - 1;
         F1;
      end;
      declare
         procedure F2;
         pragma Import (Ada, F2, "bwg_batch_pool__finalize_spec");
      begin
         F2;
      end;
      E228 := E228 - 1;
      declare
         procedure F3;
         pragma Import (Ada, F3, "system__tasking__protected_objects__entries__finalize_spec");
      begin
         F3;
      end;
      declare
         procedure F4;
         pragma Import (Ada, F4, "ada__directories__finalize_body");
      begin
         E130 := E130 - 1;
         F4;
      end;
      declare
         procedure F5;
         pragma Import (Ada, F5, "ada__directories__finalize_spec");
      begin
         F5;
      end;
      E176 := E176 - 1;
      declare
         procedure F6;
         pragma Import (Ada, F6, "system__regexp__finalize_spec");
      begin
         F6;
      end;
      E266 := E266 - 1;
      declare
         procedure F7;
         pragma Import (Ada, F7, "system__pool_global__finalize_spec");
      begin
         F7;
      end;
      E156 := E156 - 1;
      declare
         procedure F8;
         pragma Import (Ada, F8, "ada__strings__unbounded__finalize_spec");
      begin
         F8;
      end;
      E224 := E224 - 1;
      declare
         procedure F9;
         pragma Import (Ada, F9, "system__storage_pools__subpools__finalize_spec");
      begin
         F9;
      end;
      E254 := E254 - 1;
      declare
         procedure F10;
         pragma Import (Ada, F10, "ada__streams__stream_io__finalize_spec");
      begin
         F10;
      end;
      declare
         procedure F11;
         pragma Import (Ada, F11, "system__file_io__finalize_body");
      begin
         E171 := E171 - 1;
         F11;
      end;
      declare
         procedure Reraise_Library_Exception_If_Any;
            pragma Import (Ada, Reraise_Library_Exception_If_Any, "__gnat_reraise_library_exception_if_any");
      begin
         Reraise_Library_Exception_If_Any;
      end;
   end finalize_library;

   procedure adafinal is
      procedure s_stalib_adafinal;
      pragma Import (Ada, s_stalib_adafinal, "system__standard_library__adafinal");

      procedure Runtime_Finalize;
      pragma Import (C, Runtime_Finalize, "__gnat_runtime_finalize");

   begin
      if not Is_Elaborated then
         return;
      end if;
      Is_Elaborated := False;
      Runtime_Finalize;
      s_stalib_adafinal;
   end adafinal;

   type No_Param_Proc is access procedure;
   pragma Favor_Top_Level (No_Param_Proc);

   procedure adainit is
      Main_Priority : Integer;
      pragma Import (C, Main_Priority, "__gl_main_priority");
      Time_Slice_Value : Integer;
      pragma Import (C, Time_Slice_Value, "__gl_time_slice_val");
      WC_Encoding : Character;
      pragma Import (C, WC_Encoding, "__gl_wc_encoding");
      Locking_Policy : Character;
      pragma Import (C, Locking_Policy, "__gl_locking_policy");
      Queuing_Policy : Character;
      pragma Import (C, Queuing_Policy, "__gl_queuing_policy");
      Task_Dispatching_Policy : Character;
      pragma Import (C, Task_Dispatching_Policy, "__gl_task_dispatching_policy");
      Priority_Specific_Dispatching : System.Address;
      pragma Import (C, Priority_Specific_Dispatching, "__gl_priority_specific_dispatching");
      Num_Specific_Dispatching : Integer;
      pragma Import (C, Num_Specific_Dispatching, "__gl_num_specific_dispatching");
      Main_CPU : Integer;
      pragma Import (C, Main_CPU, "__gl_main_cpu");
      Interrupt_States : System.Address;
      pragma Import (C, Interrupt_States, "__gl_interrupt_states");
      Num_Interrupt_States : Integer;
      pragma Import (C, Num_Interrupt_States, "__gl_num_interrupt_states");
      Unreserve_All_Interrupts : Integer;
      pragma Import (C, Unreserve_All_Interrupts, "__gl_unreserve_all_interrupts");
      Exception_Tracebacks : Integer;
      pragma Import (C, Exception_Tracebacks, "__gl_exception_tracebacks");
      Exception_Tracebacks_Symbolic : Integer;
      pragma Import (C, Exception_Tracebacks_Symbolic, "__gl_exception_tracebacks_symbolic");
      Detect_Blocking : Integer;
      pragma Import (C, Detect_Blocking, "__gl_detect_blocking");
      Default_Stack_Size : Integer;
      pragma Import (C, Default_Stack_Size, "__gl_default_stack_size");
      Default_Secondary_Stack_Size : System.Parameters.Size_Type;
      pragma Import (C, Default_Secondary_Stack_Size, "__gnat_default_ss_size");
      Bind_Env_Addr : System.Address;
      pragma Import (C, Bind_Env_Addr, "__gl_bind_env_addr");
      Interrupts_Default_To_System : Integer;
      pragma Import (C, Interrupts_Default_To_System, "__gl_interrupts_default_to_system");

      procedure Runtime_Initialize (Install_Handler : Integer);
      pragma Import (C, Runtime_Initialize, "__gnat_runtime_initialize");

      procedure Tasking_Runtime_Initialize;
      pragma Import (C, Tasking_Runtime_Initialize, "__gnat_tasking_runtime_initialize");

      Finalize_Library_Objects : No_Param_Proc;
      pragma Import (C, Finalize_Library_Objects, "__gnat_finalize_library_objects");
      Binder_Sec_Stacks_Count : Natural;
      pragma Import (Ada, Binder_Sec_Stacks_Count, "__gnat_binder_ss_count");
      Default_Sized_SS_Pool : System.Address;
      pragma Import (Ada, Default_Sized_SS_Pool, "__gnat_default_ss_pool");

   begin
      if Is_Elaborated then
         return;
      end if;
      Is_Elaborated := True;
      Main_Priority := -1;
      Time_Slice_Value := -1;
      WC_Encoding := 'b';
      Locking_Policy := ' ';
      Queuing_Policy := ' ';
      Task_Dispatching_Policy := ' ';
      System.Restrictions.Run_Time_Restrictions :=
        (Set =>
          (False, False, False, False, False, False, False, False, 
           False, False, False, False, False, False, False, False, 
           False, False, False, False, False, False, False, False, 
           False, False, False, False, False, False, False, False, 
           False, False, False, False, False, False, False, False, 
           False, False, False, False, False, False, False, False, 
           False, False, False, False, False, False, False, False, 
           False, False, False, False, False, False, False, False, 
           False, False, False, False, False, False, False, False, 
           False, False, False, False, False, False, False, False, 
           False, False, False, True, False, False, False, False, 
           False, False, False, False, False, False, False, False, 
           False, False, False, False),
         Value => (0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
         Violated =>
          (True, False, False, False, True, True, False, False, 
           True, False, False, True, True, True, True, False, 
           False, False, False, True, False, False, True, True, 
           False, True, True, False, True, True, True, True, 
           True, False, False, False, False, True, True, False, 
           True, True, False, True, True, True, True, False, 
           True, False, True, False, False, True, True, False, 
           True, False, True, False, False, False, False, False, 
           False, True, False, True, True, True, False, False, 
           True, False, True, True, True, False, True, True, 
           False, True, True, True, True, False, False, False, 
           True, False, False, False, False, True, False, False, 
           True, False, True, False),
         Count => (0, 0, 0, 1, 0, 0, 1, 0, 4, 0),
         Unknown => (False, False, False, False, False, False, True, False, True, False));
      Priority_Specific_Dispatching :=
        Local_Priority_Specific_Dispatching'Address;
      Num_Specific_Dispatching := 0;
      Main_CPU := -1;
      Interrupt_States := Local_Interrupt_States'Address;
      Num_Interrupt_States := 0;
      Unreserve_All_Interrupts := 0;
      Exception_Tracebacks := 1;
      Exception_Tracebacks_Symbolic := 1;
      Detect_Blocking := 1;
      Default_Stack_Size := -1;

      ada_main'Elab_Body;
      Default_Secondary_Stack_Size := System.Parameters.Runtime_Default_Sec_Stack_Size;
      Binder_Sec_Stacks_Count := 1;
      Default_Sized_SS_Pool := Sec_Default_Sized_Stacks'Address;

      Runtime_Initialize (1);
      Tasking_Runtime_Initialize;

      Finalize_Library_Objects := finalize_library'access;

      Ada.Exceptions'Elab_Spec;
      System.Soft_Links'Elab_Spec;
      System.Exception_Table'Elab_Body;
      E008 := E008 + 1;
      Ada.Containers'Elab_Spec;
      E005 := E005 + 1;
      Ada.Io_Exceptions'Elab_Spec;
      E063 := E063 + 1;
      Ada.Strings'Elab_Spec;
      E047 := E047 + 1;
      Ada.Strings.Maps'Elab_Spec;
      E049 := E049 + 1;
      Ada.Strings.Maps.Constants'Elab_Spec;
      E053 := E053 + 1;
      Interfaces.C'Elab_Spec;
      E034 := E034 + 1;
      System.Exceptions'Elab_Spec;
      E017 := E017 + 1;
      System.Object_Reader'Elab_Spec;
      E080 := E080 + 1;
      System.Dwarf_Lines'Elab_Spec;
      E042 := E042 + 1;
      System.Os_Lib'Elab_Body;
      E067 := E067 + 1;
      System.Soft_Links.Initialize'Elab_Body;
      E097 := E097 + 1;
      E010 := E010 + 1;
      System.Traceback.Symbolic'Elab_Body;
      E029 := E029 + 1;
      E014 := E014 + 1;
      Ada.Assertions'Elab_Spec;
      E222 := E222 + 1;
      Ada.Strings.Utf_Encoding'Elab_Spec;
      E108 := E108 + 1;
      Ada.Tags'Elab_Spec;
      Ada.Tags'Elab_Body;
      E116 := E116 + 1;
      Ada.Strings.Text_Buffers'Elab_Spec;
      E106 := E106 + 1;
      Interfaces.C.Strings'Elab_Spec;
      E191 := E191 + 1;
      Ada.Streams'Elab_Spec;
      E104 := E104 + 1;
      System.File_Control_Block'Elab_Spec;
      E174 := E174 + 1;
      System.Finalization_Root'Elab_Spec;
      E126 := E126 + 1;
      Ada.Finalization'Elab_Spec;
      E102 := E102 + 1;
      System.File_Io'Elab_Body;
      E171 := E171 + 1;
      Ada.Streams.Stream_Io'Elab_Spec;
      E254 := E254 + 1;
      System.Storage_Pools'Elab_Spec;
      E178 := E178 + 1;
      System.Storage_Pools.Subpools'Elab_Spec;
      E224 := E224 + 1;
      Ada.Strings.Unbounded'Elab_Spec;
      E156 := E156 + 1;
      System.Task_Info'Elab_Spec;
      E201 := E201 + 1;
      Ada.Calendar'Elab_Spec;
      Ada.Calendar'Elab_Body;
      E132 := E132 + 1;
      Ada.Calendar.Delays'Elab_Body;
      E216 := E216 + 1;
      Ada.Calendar.Time_Zones'Elab_Spec;
      E143 := E143 + 1;
      Ada.Real_Time'Elab_Spec;
      Ada.Real_Time'Elab_Body;
      E250 := E250 + 1;
      System.Pool_Global'Elab_Spec;
      E266 := E266 + 1;
      System.Regexp'Elab_Spec;
      E176 := E176 + 1;
      Ada.Directories'Elab_Spec;
      Ada.Directories'Elab_Body;
      E130 := E130 + 1;
      System.Tasking.Initialization'Elab_Body;
      E232 := E232 + 1;
      System.Tasking.Protected_Objects'Elab_Body;
      E183 := E183 + 1;
      System.Tasking.Protected_Objects.Entries'Elab_Spec;
      E228 := E228 + 1;
      System.Tasking.Queuing'Elab_Body;
      E240 := E240 + 1;
      System.Tasking.Stages'Elab_Body;
      E246 := E246 + 1;
      E180 := E180 + 1;
      E260 := E260 + 1;
      E218 := E218 + 1;
      E264 := E264 + 1;
      E258 := E258 + 1;
      E262 := E262 + 1;
      E252 := E252 + 1;
      Bwg_Batch_Pool'Elab_Spec;
      Bwg_Batch_Pool'Elab_Body;
      E214 := E214 + 1;
      E272 := E272 + 1;
   end adainit;

   procedure Ada_Main_Program;
   pragma Import (Ada, Ada_Main_Program, "_ada_gui_main");

   function main
     (argc : Integer;
      argv : System.Address;
      envp : System.Address)
      return Integer
   is
      procedure Initialize (Addr : System.Address);
      pragma Import (C, Initialize, "__gnat_initialize");

      procedure Finalize;
      pragma Import (C, Finalize, "__gnat_finalize");
      SEH : aliased array (1 .. 2) of Integer;

      Ensure_Reference : aliased System.Address := Ada_Main_Program_Name'Address;
      pragma Volatile (Ensure_Reference);

   begin
      if gnat_argc = 0 then
         gnat_argc := argc;
         gnat_argv := argv;
      end if;
      gnat_envp := envp;

      Initialize (SEH'Address);
      adainit;
      Ada_Main_Program;
      adafinal;
      Finalize;
      return (gnat_exit_status);
   end;

--  BEGIN Object file/option list
   --   D:\Projects\Bia2Gna\BrainWaveGen2Gnaural\obj\bwg_types.o
   --   D:\Projects\Bia2Gna\BrainWaveGen2Gnaural\obj\bwg_app_common.o
   --   D:\Projects\Bia2Gna\BrainWaveGen2Gnaural\obj\bwg_curve_math.o
   --   D:\Projects\Bia2Gna\BrainWaveGen2Gnaural\obj\bwg_parser.o
   --   D:\Projects\Bia2Gna\BrainWaveGen2Gnaural\obj\bwg_wav_synth.o
   --   D:\Projects\Bia2Gna\BrainWaveGen2Gnaural\obj\gnaural_converter.o
   --   D:\Projects\Bia2Gna\BrainWaveGen2Gnaural\obj\gnaural_xml.o
   --   D:\Projects\Bia2Gna\BrainWaveGen2Gnaural\obj\bwg_file_io.o
   --   D:\Projects\Bia2Gna\BrainWaveGen2Gnaural\obj\bwg_batch_pool.o
   --   D:\Projects\Bia2Gna\BrainWaveGen2Gnaural\obj\win32_unicode_api.o
   --   D:\Projects\Bia2Gna\BrainWaveGen2Gnaural\obj\gui_main.o
   --   -L.\
   --   -LD:\Projects\Bia2Gna\BrainWaveGen2Gnaural\obj\
   --   -LC:\users\v\appdata\local\alire\cache\toolchains\gnat_native_16.1.0_bbd69633\lib\gcc\x86_64-w64-mingw32\16.1.0\adalib\
   --   -LC:/users/v/appdata/local/alire/cache/toolchains/gnat_native_16.1.0_bbd69633/lib/gcc/x86_64-w64-mingw32/16.1.0/adalib/
   --   -static
   --   -lgnarl
   --   -lgnat
   --   -Xlinker
   --   --stack=0x800000,0x1000
   --   -mthreads
   --   -Wl,--stack=0x2000000
--  END Object file/option list   

end ada_main;
