pragma Warnings (Off);
pragma Ada_95;
pragma Source_File_Name (ada_main, Spec_File_Name => "b__test_bwg2gnaural.ads");
pragma Source_File_Name (ada_main, Body_File_Name => "b__test_bwg2gnaural.adb");
pragma Suppress (Overflow_Check);

with System.Restrictions;
with Ada.Exceptions;

package body ada_main is

   E073 : Short_Integer; pragma Import (Ada, E073, "system__os_lib_E");
   E011 : Short_Integer; pragma Import (Ada, E011, "ada__exceptions_E");
   E015 : Short_Integer; pragma Import (Ada, E015, "system__soft_links_E");
   E024 : Short_Integer; pragma Import (Ada, E024, "system__exception_table_E");
   E037 : Short_Integer; pragma Import (Ada, E037, "ada__containers_E");
   E069 : Short_Integer; pragma Import (Ada, E069, "ada__io_exceptions_E");
   E053 : Short_Integer; pragma Import (Ada, E053, "ada__strings_E");
   E055 : Short_Integer; pragma Import (Ada, E055, "ada__strings__maps_E");
   E059 : Short_Integer; pragma Import (Ada, E059, "ada__strings__maps__constants_E");
   E042 : Short_Integer; pragma Import (Ada, E042, "interfaces__c_E");
   E025 : Short_Integer; pragma Import (Ada, E025, "system__exceptions_E");
   E086 : Short_Integer; pragma Import (Ada, E086, "system__object_reader_E");
   E048 : Short_Integer; pragma Import (Ada, E048, "system__dwarf_lines_E");
   E017 : Short_Integer; pragma Import (Ada, E017, "system__soft_links__initialize_E");
   E036 : Short_Integer; pragma Import (Ada, E036, "system__traceback__symbolic_E");
   E230 : Short_Integer; pragma Import (Ada, E230, "ada__assertions_E");
   E128 : Short_Integer; pragma Import (Ada, E128, "ada__strings__utf_encoding_E");
   E136 : Short_Integer; pragma Import (Ada, E136, "ada__tags_E");
   E126 : Short_Integer; pragma Import (Ada, E126, "ada__strings__text_buffers_E");
   E199 : Short_Integer; pragma Import (Ada, E199, "interfaces__c__strings_E");
   E124 : Short_Integer; pragma Import (Ada, E124, "ada__streams_E");
   E176 : Short_Integer; pragma Import (Ada, E176, "system__file_control_block_E");
   E146 : Short_Integer; pragma Import (Ada, E146, "system__finalization_root_E");
   E122 : Short_Integer; pragma Import (Ada, E122, "ada__finalization_E");
   E173 : Short_Integer; pragma Import (Ada, E173, "system__file_io_E");
   E182 : Short_Integer; pragma Import (Ada, E182, "ada__streams__stream_io_E");
   E180 : Short_Integer; pragma Import (Ada, E180, "system__storage_pools_E");
   E232 : Short_Integer; pragma Import (Ada, E232, "system__storage_pools__subpools_E");
   E158 : Short_Integer; pragma Import (Ada, E158, "ada__strings__unbounded_E");
   E209 : Short_Integer; pragma Import (Ada, E209, "system__task_info_E");
   E105 : Short_Integer; pragma Import (Ada, E105, "ada__calendar_E");
   E224 : Short_Integer; pragma Import (Ada, E224, "ada__calendar__delays_E");
   E116 : Short_Integer; pragma Import (Ada, E116, "ada__calendar__time_zones_E");
   E258 : Short_Integer; pragma Import (Ada, E258, "ada__real_time_E");
   E186 : Short_Integer; pragma Import (Ada, E186, "ada__text_io_E");
   E270 : Short_Integer; pragma Import (Ada, E270, "system__pool_global_E");
   E178 : Short_Integer; pragma Import (Ada, E178, "system__regexp_E");
   E103 : Short_Integer; pragma Import (Ada, E103, "ada__directories_E");
   E240 : Short_Integer; pragma Import (Ada, E240, "system__tasking__initialization_E");
   E191 : Short_Integer; pragma Import (Ada, E191, "system__tasking__protected_objects_E");
   E236 : Short_Integer; pragma Import (Ada, E236, "system__tasking__protected_objects__entries_E");
   E248 : Short_Integer; pragma Import (Ada, E248, "system__tasking__queuing_E");
   E254 : Short_Integer; pragma Import (Ada, E254, "system__tasking__stages_E");
   E188 : Short_Integer; pragma Import (Ada, E188, "bwg_app_common_E");
   E264 : Short_Integer; pragma Import (Ada, E264, "bwg_curve_math_E");
   E226 : Short_Integer; pragma Import (Ada, E226, "bwg_parser_E");
   E268 : Short_Integer; pragma Import (Ada, E268, "bwg_wav_synth_E");
   E262 : Short_Integer; pragma Import (Ada, E262, "gnaural_converter_E");
   E266 : Short_Integer; pragma Import (Ada, E266, "gnaural_xml_E");
   E260 : Short_Integer; pragma Import (Ada, E260, "bwg_file_io_E");
   E222 : Short_Integer; pragma Import (Ada, E222, "bwg_batch_pool_E");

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
         E222 := E222 - 1;
         F1;
      end;
      declare
         procedure F2;
         pragma Import (Ada, F2, "bwg_batch_pool__finalize_spec");
      begin
         F2;
      end;
      E236 := E236 - 1;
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
         E103 := E103 - 1;
         F4;
      end;
      declare
         procedure F5;
         pragma Import (Ada, F5, "ada__directories__finalize_spec");
      begin
         F5;
      end;
      E178 := E178 - 1;
      declare
         procedure F6;
         pragma Import (Ada, F6, "system__regexp__finalize_spec");
      begin
         F6;
      end;
      E270 := E270 - 1;
      declare
         procedure F7;
         pragma Import (Ada, F7, "system__pool_global__finalize_spec");
      begin
         F7;
      end;
      E186 := E186 - 1;
      declare
         procedure F8;
         pragma Import (Ada, F8, "ada__text_io__finalize_spec");
      begin
         F8;
      end;
      E158 := E158 - 1;
      declare
         procedure F9;
         pragma Import (Ada, F9, "ada__strings__unbounded__finalize_spec");
      begin
         F9;
      end;
      E232 := E232 - 1;
      declare
         procedure F10;
         pragma Import (Ada, F10, "system__storage_pools__subpools__finalize_spec");
      begin
         F10;
      end;
      E182 := E182 - 1;
      declare
         procedure F11;
         pragma Import (Ada, F11, "ada__streams__stream_io__finalize_spec");
      begin
         F11;
      end;
      declare
         procedure F12;
         pragma Import (Ada, F12, "system__file_io__finalize_body");
      begin
         E173 := E173 - 1;
         F12;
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
           False, False, False, False, False, True, True, False, 
           True, True, False, True, True, True, True, False, 
           True, False, True, False, False, True, True, False, 
           True, False, True, False, False, False, False, False, 
           False, True, False, True, True, True, False, False, 
           True, False, True, True, True, False, True, True, 
           False, True, True, True, True, False, False, False, 
           True, False, False, False, False, True, False, False, 
           True, False, True, False),
         Count => (0, 0, 0, 1, 0, 0, 1, 0, 3, 0),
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
      E024 := E024 + 1;
      Ada.Containers'Elab_Spec;
      E037 := E037 + 1;
      Ada.Io_Exceptions'Elab_Spec;
      E069 := E069 + 1;
      Ada.Strings'Elab_Spec;
      E053 := E053 + 1;
      Ada.Strings.Maps'Elab_Spec;
      E055 := E055 + 1;
      Ada.Strings.Maps.Constants'Elab_Spec;
      E059 := E059 + 1;
      Interfaces.C'Elab_Spec;
      E042 := E042 + 1;
      System.Exceptions'Elab_Spec;
      E025 := E025 + 1;
      System.Object_Reader'Elab_Spec;
      E086 := E086 + 1;
      System.Dwarf_Lines'Elab_Spec;
      E048 := E048 + 1;
      System.Os_Lib'Elab_Body;
      E073 := E073 + 1;
      System.Soft_Links.Initialize'Elab_Body;
      E017 := E017 + 1;
      E015 := E015 + 1;
      System.Traceback.Symbolic'Elab_Body;
      E036 := E036 + 1;
      E011 := E011 + 1;
      Ada.Assertions'Elab_Spec;
      E230 := E230 + 1;
      Ada.Strings.Utf_Encoding'Elab_Spec;
      E128 := E128 + 1;
      Ada.Tags'Elab_Spec;
      Ada.Tags'Elab_Body;
      E136 := E136 + 1;
      Ada.Strings.Text_Buffers'Elab_Spec;
      E126 := E126 + 1;
      Interfaces.C.Strings'Elab_Spec;
      E199 := E199 + 1;
      Ada.Streams'Elab_Spec;
      E124 := E124 + 1;
      System.File_Control_Block'Elab_Spec;
      E176 := E176 + 1;
      System.Finalization_Root'Elab_Spec;
      E146 := E146 + 1;
      Ada.Finalization'Elab_Spec;
      E122 := E122 + 1;
      System.File_Io'Elab_Body;
      E173 := E173 + 1;
      Ada.Streams.Stream_Io'Elab_Spec;
      E182 := E182 + 1;
      System.Storage_Pools'Elab_Spec;
      E180 := E180 + 1;
      System.Storage_Pools.Subpools'Elab_Spec;
      E232 := E232 + 1;
      Ada.Strings.Unbounded'Elab_Spec;
      E158 := E158 + 1;
      System.Task_Info'Elab_Spec;
      E209 := E209 + 1;
      Ada.Calendar'Elab_Spec;
      Ada.Calendar'Elab_Body;
      E105 := E105 + 1;
      Ada.Calendar.Delays'Elab_Body;
      E224 := E224 + 1;
      Ada.Calendar.Time_Zones'Elab_Spec;
      E116 := E116 + 1;
      Ada.Real_Time'Elab_Spec;
      Ada.Real_Time'Elab_Body;
      E258 := E258 + 1;
      Ada.Text_Io'Elab_Spec;
      Ada.Text_Io'Elab_Body;
      E186 := E186 + 1;
      System.Pool_Global'Elab_Spec;
      E270 := E270 + 1;
      System.Regexp'Elab_Spec;
      E178 := E178 + 1;
      Ada.Directories'Elab_Spec;
      Ada.Directories'Elab_Body;
      E103 := E103 + 1;
      System.Tasking.Initialization'Elab_Body;
      E240 := E240 + 1;
      System.Tasking.Protected_Objects'Elab_Body;
      E191 := E191 + 1;
      System.Tasking.Protected_Objects.Entries'Elab_Spec;
      E236 := E236 + 1;
      System.Tasking.Queuing'Elab_Body;
      E248 := E248 + 1;
      System.Tasking.Stages'Elab_Body;
      E254 := E254 + 1;
      E188 := E188 + 1;
      E264 := E264 + 1;
      E226 := E226 + 1;
      E268 := E268 + 1;
      E262 := E262 + 1;
      E266 := E266 + 1;
      E260 := E260 + 1;
      Bwg_Batch_Pool'Elab_Spec;
      Bwg_Batch_Pool'Elab_Body;
      E222 := E222 + 1;
   end adainit;

   procedure Ada_Main_Program;
   pragma Import (Ada, Ada_Main_Program, "_ada_test_bwg2gnaural");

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
   --   D:\Projects\Bia2Gna\BrainWaveGen2Gnaural\obj\tests\bwg_types.o
   --   D:\Projects\Bia2Gna\BrainWaveGen2Gnaural\obj\tests\bwg_app_common.o
   --   D:\Projects\Bia2Gna\BrainWaveGen2Gnaural\obj\tests\bwg_curve_math.o
   --   D:\Projects\Bia2Gna\BrainWaveGen2Gnaural\obj\tests\bwg_parser.o
   --   D:\Projects\Bia2Gna\BrainWaveGen2Gnaural\obj\tests\bwg_wav_synth.o
   --   D:\Projects\Bia2Gna\BrainWaveGen2Gnaural\obj\tests\gnaural_converter.o
   --   D:\Projects\Bia2Gna\BrainWaveGen2Gnaural\obj\tests\gnaural_xml.o
   --   D:\Projects\Bia2Gna\BrainWaveGen2Gnaural\obj\tests\bwg_file_io.o
   --   D:\Projects\Bia2Gna\BrainWaveGen2Gnaural\obj\tests\bwg_batch_pool.o
   --   D:\Projects\Bia2Gna\BrainWaveGen2Gnaural\obj\tests\test_bwg2gnaural.o
   --   -L.\
   --   -LD:\Projects\Bia2Gna\BrainWaveGen2Gnaural\obj\tests\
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
