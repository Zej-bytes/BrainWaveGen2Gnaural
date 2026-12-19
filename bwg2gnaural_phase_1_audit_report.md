# Phase 1 Audit Report: `bwg2gnaural` (Ada 2022 / SPARK 2014)

> **Verification Case Study Context:** This report captures **Phase 1 (Baseline Audit)** of a gated two-phase *Audit → Scope Selection → Verified Remediation* workflow driven by a custom neuro-symbolic Ada/SPARK AI Auditor skill combining formal SMT proof (`gnatprove`), third-party Ada static and bounded-verification analysis (`AdaLang Analyzer`), and compiler/runtime hardening gates.

## Executive Verification Snapshot

| Metric | Baseline Result |
| :--- | :--- |
| **GNATprove Formal Checks (`src/core/`, Level 2)** | **1,252 / 1,252 proved** (`216` flow, `1,036` SMT provers; `0` unproved, `0` justified, `1` flow warning) |
| **SPARK Assurance Level** | **Silver (AoRTE) verified** on `src/core/`; partial Gold |
| **AdaLang Analyzer (`--recommended`)** | `62` diagnostics (`0` Critical, **`21` High**, `36` Medium, `5` Low) |
| **AdaLang Analyzer (`--spark --verify`)** | `171` diagnostics (`81` in `src/core/`); **`0` `Definite_Error`**, `4,204` `Proved_Safe` |
| **GPRbuild & Unit Test Suite (`-gnata`)** | `0` warnings / `0` errors; **57 / 57 tests passed** |
| **Binary Exploit-Mitigation Check** | **FAIL** — `__enable_execute_stack` trampoline present in `bwg2gnaural_gui.exe` |
| **Internal 7-Dimension Regression Index** | **71 / 100 (`NEEDS REWORK`)** — No Hard-Fail caps triggered |

---

## 0. Context and Assurance Target

| Item | Value |
| :--- | :--- |
| **Repository** | `bwg2gnaural` (baseline commit `d9793cb`, clean working tree) |
| **Language** | Ada 2022 (`-gnat2022`), SPARK 2014 |
| **Compiler & Prover Toolchain** | GNAT FSF 16.1.0, GPRbuild 26.0.0 (`x86_64-w64-mingw32`), GNATprove FSF 16.1.0 (CVC5 1.3.2, Z3 4.15.4, Alt-Ergo 2.6.1) via Alire |
| **Static & Bounded Analyzer** | `adalang_analyzer` v1.17.9 (third-party Libadalang-based static & bounded scalar verification analyzer) |
| **Concurrency Profile** | Sequential SPARK core; non-SPARK desktop worker pool (`Bwg_Batch_Pool`). Ravenscar/Jorvik: N/A (desktop Win32 GUI/CLI application) |
| **SPARK Boundary Split** | `src/core/*`: `SPARK_Mode (On)` on spec and body. `src/app`, `src/cli`, `src/gui`: `SPARK_Mode (Off)` on spec and body |
| **Target Assurance Level** | **Silver (Absence of Run-Time Errors / AoRTE)** baseline, assessing readiness toward **Gold** |

**Scope Limitations & Confidence Caps:**

- No partition-wide `gnat.adc` restriction file or `alire.toml` manifest is present at baseline; toolchains are resolved via Alire environment setup (matching `verify.ps1`).
- No concurrency stress or fault-injection tests exist at baseline. The 57 `-gnata` unit tests exercise core and application helpers rather than GUI callbacks or worker failure paths.
- Worst-case execution time (WCET) and static stack-usage analysis (`-fstack-usage` / `GNATstack`) were not performed in Phase 1.
- Running `adalang_analyzer --verify` requires the GNATprove-bundled `cvc5` and `z3` solvers on `PATH`; without solvers on `PATH`, 1,049 core obligations fall back to `Unproved (prover portfolio unavailable)`. All reported metrics below use the full solver `PATH`.
- Passing `--spark --verify` causes `adalang_analyzer` to note that `--verify` supersedes `--spark`; cross-checking against a standalone `--spark` run (170 findings vs. 171 under `--verify`, differing only by 1 `Constant_Condition` hit) confirmed zero loss of SPARK rule coverage.

---

## 1. Audit Summary & Top Blockers

- **SPARK Core Status:** **Silver achieved on `src/core/`** (`1,252 / 1,252` checks proved by GNATprove, `0` justified, `0` unproved). Whole-program assurance is held back by concurrency, filesystem, and Win32 callback hazards in the `SPARK_Mode (Off)` boundary layer.
- **Toolchain Gates Executed:**
  - `adalang_analyzer --recommended -P bwg2gnaural.gpr`
  - `adalang_analyzer --spark --verify -P bwg2gnaural.gpr` (with CVC5/Z3 solvers on `PATH`)
  - `adalang_analyzer --spark -P bwg2gnaural.gpr` (rule-coverage cross-check)
  - `gprbuild -P bwg2gnaural.gpr -f`: `0` warnings, `0` errors
  - `gprbuild -P tests/run_tests.gpr -f` + test runner: **57 passed / 0 failed**
  - `gnatprove -P bwg2gnaural.gpr -j0 --mode=all --level=2 --counterexamples=on --report=all`: exit `0` (89 s)
- **Top 3 Blockers:**
  1. **F-01 (CRITICAL):** Parallel in-place export can assign two worker jobs to the same output and `.bwgtmp` temporary file path, causing silent data corruption or lost output.
  2. **F-02 (HIGH):** `Dir_Mutex` is never released if `Ensure_Dir_Exists` raises an exception inside its handler, deadlocking the worker batch and hanging the CLI or GUI.
  3. **F-04 (HIGH):** Public core contracts prove AoRTE (Silver) but omit key functional (Gold) guarantees such as parser forward progress, curve evaluation bounds, and non-truncation of formatted XML buffers.

---

## 2. Internal Rubric Breakdown (7-Dimension Regression Index)

*Note: The 100-point rubric below is an internal auditor scoring index used to track structural remediation deltas across phases alongside raw tool metrics.*

| # | Dimension | Earned / Max | Deductions | Key Justification |
| :--- | :--- | :--- | :--- | :--- |
| 1 | SPARK Subset & Boundary Integrity | **12 / 15** | F-03 (−2), F-14 (−1) | Core is `SPARK_Mode (On)` on specs and bodies with zero `Annotate`/`Assume`/`Suppress`; GNATprove analyzed 78/78 core subprograms. `Unchecked_Conversion` is confined to `SPARK_Mode (Off)` Win32 bindings and size-matched. Nested `Window_Proc` using `'Unrestricted_Access` emits an executable-stack trampoline, and Win32 structs lack compile-time size assertions. |
| 2 | Strong Typing & Domain Modeling | **12 / 15** | F-11 (−3) | Ranged subtypes are used throughout the core (`Curve_X`, `Volume_Bps`, `Freq_MHz`, `Duration_Ms_T`, bounded strings). Remaining gaps: curve-X monotonicity is enforced procedurally, `Repeat_Count = 0` acts as a sentinel, and `Header_Size` / offsets use plain `Natural`. |
| 3 | Data & Information Flow (Bronze) | **13 / 15** | F-10 (−1.5), F-15 (−0.5) | GNATprove flow reports `0` errors (`125` Initialization, `37` Data Dependencies, and `22` Non-Aliasing checks proved). `Global => null` appears on every public core subprogram, but explicit `Depends` contracts are omitted (56 AdaLang hits) and `Reset_Curve` triggers 1 flow warning. |
| 4 | AoRTE & Proof Readiness (Silver) | **17 / 20** | F-08 (−1.5), F-06 (−1.5) | GNATprove proved `694` run-time checks, `154` assertions, and `40` termination checks (`0` unproved/justified). AdaLang reports `0` `Definite_Error`. Deductions reflect `SPARK_Mode (Off)` boundary risks: broad `when others` handlers collapsing faults into `Success := False` and an unguarded worker-exit exception path. |
| 5 | Contracts & Ghost (Gold/Platinum) | **7 / 15** | F-04 (−6), F-18 (−1), F-16 (−1) | Postconditions mostly express range facts supporting AoRTE. Missing functional `Post`s on `Eval_Curve`, `Parse_Preset` forward progress, `Convert_Preset` entry invariants, and `Format_*` buffer non-truncation. No `Contract_Cases` or Ghost lemmas yet. |
| 6 | Concurrency, Real-Time & Resource Safety | **4 / 10** | F-01 (−2), F-02 (−2), F-05 (−1), F-06 (−0.5), F-12 (−0.5) | Protected barriers are pure Booleans with no blocking I/O inside protected bodies, and `Detect_Blocking` is present. However, the worker pool has a mutex leak on exception, an output-file race, an orphan-worker use-after-free hazard on partial spawn failure, unbounded joins, and an uncapped `--jobs` flag. |
| 7 | Idiomatic Ada & Build/Prover Hygiene | **6 / 10** | F-09 (−3), F-17 (−1) | `-gnatwa -gnata -fstack-check` builds cleanly, but `-gnatwe` and `-gnatVa` are absent, `-gnatwC` suppresses constant-condition warnings (masking F-16), `gnat.adc` restrictions are missing, and `Prove` lacks `--warnings=error`. |
| | **Total** | **71 / 100** | | **Verdict: `NEEDS REWORK`** |

**Hard-Fail Gate Review (None Triggered):**

- *Silent Critical Exception Gate (Cap 40):* The sole `when others => null` (`src/app/bwg_file_io.adb#L33`) is a best-effort temporary-file cleanup with a documented rationale, recorded under F-08.
- *Unchecked Memory Gate (Cap 50):* All 4 `Unchecked_Conversion` instances (`src/app/win32_unicode_api.adb#L28-L31`) convert pointer-sized Win32 scalars (`mod 2**Standard'Address_Size`) inside `SPARK_Mode (Off)` FFI wrappers and never cross into the SPARK core (recorded under F-14 for compile-time layout assertions).
- *Vacuous Proof Gate (Cap 60):* Zero `Pre => False`, zero vacuous postconditions, and zero `pragma Annotate`.

---

## 3. Findings Register (CRITICAL → LOW)

### [F-01] [CRITICAL] Parallel in-place export: output and temp-file path collision race

- **Location:**
  - [`src/gui/gui_main.adb#L772-L790`](../../src/gui/gui_main.adb#L772-L790) (`Gui_Main.Do_Convert_All_In_Place`)
  - [`src/app/bwg_file_io.adb#L157`](../../src/app/bwg_file_io.adb#L157) and [`#L256`](../../src/app/bwg_file_io.adb#L256)
- **Dimension 6** | `[Static Inspection]`
- **Issue:**
  - For single-preset `.bwg` files, `Target_Dir := Src_Dir` and `Base_Name := Safe.Data (1 .. Safe.Len)` without an index or source-filename prefix.
  - Two source files in the same folder whose sanitized preset names collide produce identical `Out_Path` and `Tmp_Path := Path & ".bwgtmp"` strings. Collisions occur on NTFS case variants (`"Relax"` vs. `"relax"`) or non-ASCII preset titles that `Sanitize_Filename` normalizes to `"preset"`.
  - `Start_Batch` executes jobs concurrently across up to `Number_Of_CPUs` workers; colliding workers truncate/write the same temp file and race inside `Commit_Temp_File`, silently losing or interleaving output while reporting success.
- **Fix:**
  1. Deduplicate output paths case-insensitively when constructing `Jobs`.
  2. Include a unique per-job identifier in temporary filenames.
  ```ada
  --  src/app/bwg_file_io.adb
  Tmp_Path : constant String :=
    Path & "." & Ada.Strings.Fixed.Trim (Job_Id'Image, Ada.Strings.Both) & ".bwgtmp";

  --  src/gui/gui_main.adb: before Append (Jobs, ...)
  if Out_Paths.Contains (Lower_Ascii (File_Path)) then
     File_Path := Compose (Target_Dir, Base_Name & "_" & Img (Dup_N), Ext_Str);
  end if;
  ```
- **Verification:** Add a `-gnata` unit test constructing two single-preset inputs (`A.bwg` and `B.bwg`) with matching preset names (`"Relax"`), run the in-place job builder, and assert distinct output paths.

### [F-02] [HIGH] `Dir_Mutex` is never released on exception path, deadlocking the batch

- **Location:** [`src/app/bwg_batch_pool.adb#L41-L58`](../../src/app/bwg_batch_pool.adb#L41-L58) (`Bwg_Batch_Pool.Ensure_Dir_Exists`)
- **Dimension 6** | `[AdaLang-Verified: Uninitialized_Output, High, 41:47]` + `[Static Inspection]`
- **Issue:**
  - When `Create_Path (Dir)` raises `Name_Error` on an invalid path (e.g., `a<b`), the exception handler calls `Exists (Dir)`, which raises `Name_Error` a second time (Ada RM A.16).
  - Propagation exits `Ensure_Dir_Exists` before `Dir_Mutex.Release` (line 57) executes.
  - Subsequent workers block indefinitely on `entry Acquire when not Locked`, preventing `Wait_All_Done` from opening and hanging the CLI or GUI on exit.
- **Fix:**
  ```ada
  procedure Ensure_Dir_Exists (Dir : String; Ok : out Boolean) is
  begin
     Ok := False;
     if Dir'Length = 0 then Ok := True; return; end if;
     Dir_Mutex.Acquire;
     begin
        if not Ada.Directories.Exists (Dir) then
           Ada.Directories.Create_Path (Dir);
        end if;
        Ok := True;
     exception
        when Ada.IO_Exceptions.Name_Error | Ada.IO_Exceptions.Use_Error =>
           Ok := False;
     end;
     Dir_Mutex.Release;
  end Ensure_Dir_Exists;
  ```
  *(Prefer a `Limited_Controlled` RAII lock guard so unexpected non-I/O exceptions also release `Dir_Mutex`.)*
- **Verification:** Confirm `Uninitialized_Output` clears in `adalang_analyzer --recommended`, and add a bounded-timeout test calling `Ensure_Dir_Exists ("bad<dir", Ok)` twice consecutively.

### [F-03] [HIGH] Nested `Window_Proc` `'Unrestricted_Access` emits an executable-stack trampoline

- **Location:** [`src/gui/gui_main.adb#L1228`](../../src/gui/gui_main.adb#L1228) (`Window_Proc` declared at `#L967`, nested inside `procedure Gui_Main` at `#L21`)
- **Dimension 1** | `[Static Inspection]` (confirmed via binary symbol scan showing `__enable_execute_stack` in `bwg2gnaural_gui.exe`)
- **Issue:**
  - `Window_Proc` references `Gui_Main`'s local `G_*` variables. Taking a `Stdcall` foreign-convention access to a nested subprogram forces GCC to generate an executable-stack trampoline.
  - Marking stack pages executable at runtime weakens DEP and fails under Windows CET / Arbitrary Code Guard (ACG) policies. `G_Listener'Unchecked_Access` (`#L512`) relies on the same stack-frame lifetime.
- **Fix:** Hoist `G_*` state, `Window_Proc`, and `Gui_Batch_Listener` into a library-level `Gui_App` package (`SPARK_Mode (Off)`), bind callbacks with standard `'Access`, and enforce `pragma Restrictions (No_Implicit_Dynamic_Code)`.
- **Verification:** Confirm `__enable_execute_stack` is absent from the compiled GUI executable and `gprbuild` succeeds cleanly.

### [F-04] [HIGH] Public core contracts lack functional (Gold) guarantees

- **Location & Issue:**
  - [`src/core/bwg_parser.ads#L43`](../../src/core/bwg_parser.ads#L43) (`Parse_Preset`): `Post` omits forward progress (`Next_Offset > Offset`) and structural well-formedness (`Preset.Num_Stages >= 1`), even though private `Skip_Preset_Record` (`src/core/bwg_parser.adb#L892`) already proves progress.
  - [`src/core/bwg_curve_math.ads#L9`](../../src/core/bwg_curve_math.ads#L9) (`Eval_Curve`): carries no `Post` specifying empty-curve or endpoint behavior.
  - [`src/core/gnaural_converter.ads#L18`](../../src/core/gnaural_converter.ads#L18) (`Convert_Preset`): lacks postconditions tying voice IDs and `Entry_Count` bounds to schedule invariants.
  - [`src/core/gnaural_xml.ads#L33-L53`](../../src/core/gnaural_xml.ads#L33-L53) (`Format_*`): `Append_Char` (`src/core/gnaural_xml.adb#L27`) saturates silently when `Buf` is full; without `Post => Last < Buf'Last`, silent XML truncation is not ruled out by proof.
- **Dimension 5** | `[Static Inspection]`
- **Fix:** Strengthen public postconditions (without tightening caller preconditions):
  ```ada
  --  Parse_Preset
  Post => (if Status = Status_Ok then
             Next_Offset > Offset and then Next_Offset <= Data'Length
             and then Preset.Num_Stages >= 1);

  --  Eval_Curve
  Post => (if Curve.Count = 0 then Eval_Curve'Result = 0
           elsif X <= Curve.Points (1).X then Eval_Curve'Result = Curve.Points (1).Value);

  --  Format_Entry / Format_Voice_Header / Format_Schedule_Header
  Post => Last < Buf'Last; -- proves zero silent buffer saturation
  ```
- **Verification:** Discharge all new VCs under `gnatprove --mode=all --level=2` with `0` unproved checks.

### [F-05] [HIGH] `Start_Batch` partial worker-spawn failure leaves orphan workers risking use-after-free

- **Location:** [`src/app/bwg_batch_pool.adb#L296-L311`](../../src/app/bwg_batch_pool.adb#L296-L311) (`Start_Batch`)
- **Dimension 6** | `[Static Inspection]`
- **Issue:** `Tracker` initializes active worker count to `Num_W` prior to the allocation loop. If `new Batch_Worker` raises `Storage_Error` or `Tasking_Error` on worker `k`, `Run` leaks while workers `1 .. k - 1` continue reading `Job.Bytes` buffers that the CLI/GUI cleanup path subsequently frees.
- **Fix:** Guard the spawn loop; on exception, signal cancellation, adjust active worker count to `I - 1`, close the queue, join spawned workers via `Wait_And_Destroy`, and re-raise.
- **Verification:** Verify clean build and test rollback logic under simulated spawn failure.

### [F-06] [MEDIUM] Worker lifecycle: potential permanent hang on secondary listener fault & unbounded joins

- **Location:** [`src/app/bwg_batch_pool.adb#L251-L267`](../../src/app/bwg_batch_pool.adb#L251-L267), [`#L335-L342`](../../src/app/bwg_batch_pool.adb#L335-L342), and [`src/gui/gui_main.adb#L521-L535`](../../src/gui/gui_main.adb#L521-L535)
- **Dimension 4 / 6** | `[Static Inspection]`
- **Issue:** An exception raised inside `Listener.On_Batch_Event` within the task-level exception handler bypasses `Worker_Exiting`, leaving `Wait_All_Done` closed permanently with no join timeout. Additionally, the GUI drains the completion snapshot before reclaiming the batch handle.
- **Fix:** Ensure `Worker_Exiting` executes idempotently via a local state flag, isolate listener callbacks inside non-raising wrappers, enforce an `Ada.Real_Time` join deadline, and reclaim the GUI batch before UI rendering.
- **Verification:** Add a fault-injecting listener unit test asserting bounded completion.

### [F-07] [MEDIUM] `Commit_Temp_File` delete-then-rename sequence is non-atomic

- **Location:** [`src/app/bwg_file_io.adb#L38-L54`](../../src/app/bwg_file_io.adb#L38-L54)
- **Dimension 6** | `[Static Inspection]`
- **Issue:** If `Rename` fails after `Delete_File (Final_Path)` (e.g., transient AV or file-sharing lock), the handler deletes the temp file as well, destroying both prior and new outputs.
- **Fix:** Bind Win32 `MoveFileExW` with `MOVEFILE_REPLACE_EXISTING or MOVEFILE_WRITE_THROUGH` for atomic replacement and preserve the temp file if replacement fails.
- **Verification:** Add a concurrent atomic-overwrite test.

### [F-08] [MEDIUM] Broad exception masking at the I/O boundary

- **Location:** [`src/app/bwg_file_io.adb#L33`](../../src/app/bwg_file_io.adb#L33), [`#L118-L129`](../../src/app/bwg_file_io.adb#L118-L129), [`#L217-L223`](../../src/app/bwg_file_io.adb#L217-L223), [`#L295-L301`](../../src/app/bwg_file_io.adb#L295-L301)
- **Dimension 4** | `[AdaLang-Verified: Exception_Swallowed, High, 33:7]` + `[Static Inspection]`
- **Issue:** `when others => null` and catch-all `Success := False` wrappers swallow `Storage_Error`/`Program_Error` and discard failure diagnostics (`Exception_Name` / `Exception_Message`).
- **Fix:** Narrow handlers to `Ada.IO_Exceptions` subtypes, propagate structured error messages, and allow non-I/O runtime faults to surface.
- **Verification:** Confirm `Exception_Swallowed` drops to `0` in `adalang_analyzer --recommended`.

### [F-09] [MEDIUM] Compiler and prover switches omit strict regression gates

- **Location:** [`bwg2gnaural.gpr#L18-L38`](../../bwg2gnaural.gpr#L18-L38), [`tests/run_tests.gpr#L12-L21`](../../tests/run_tests.gpr#L12-L21)
- **Dimension 7** | `[Static Inspection]` + `[AdaLang-Verified: Constant_Condition, Medium, bwg_wav_synth.adb:111:13]`
- **Issue:** Build omits `-gnatwe` and `-gnatVa`, actively disables constant-condition warnings via `-gnatwC`, lacks a global `gnat.adc`, and omits `--warnings=error` from `package Prove`.
- **Fix:** Enable `-gnatwa -gnatwe -gnatVa`, remove `-gnatwC`, wire `gnat.adc` (`Detect_Blocking`, `No_Implicit_Dynamic_Code`), and add `--checks-as-errors=on --warnings=error` to `package Prove`.

### [F-10] [MEDIUM] Missing explicit `Depends` flow contracts on SPARK core

- **Location:** 56 subprograms across [`src/core/bwg_parser.ads`](../../src/core/bwg_parser.ads), [`src/core/gnaural_xml.ads`](../../src/core/gnaural_xml.ads), and [`src/core/bwg_wav_synth.ads`](../../src/core/bwg_wav_synth.ads)
- **Dimension 3** | `[AdaLang-Verified: Missing_Depends_Contract, Medium x56]`
- **Fix:** Declare explicit `Depends` aspects on all core procedures and verify `0` flow warnings under `gnatprove --mode=flow`.

### [F-11] [MEDIUM] Domain invariants enforced procedurally rather than via types

- **Location:** [`src/core/bwg_types.ads#L63-L67`](../../src/core/bwg_types.ads#L63-L67), [`#L87`](../../src/core/bwg_types.ads#L87), [`#L122`](../../src/core/bwg_types.ads#L122)
- **Dimension 2** | `[Static Inspection]`
- **Issue:** Curve-X monotonicity, `Repeat_Count` non-zero bounds, and `Header_Size` (`135 .. 136`) rely on parser checks rather than constrained subtypes/predicates.
- **Fix:** Introduce `Header_Size_T`, `Repeat_T`, and a monotonic `Bwg_Curve` predicate (evaluating VC cost at `--level=2`).

### [F-12] [MEDIUM] CLI `--jobs` parameter lacks an upper bound

- **Location:** [`src/cli/main.adb#L119`](../../src/cli/main.adb#L119) and [`src/app/bwg_batch_pool.adb#L291`](../../src/app/bwg_batch_pool.adb#L291)
- **Dimension 6** | `[Static Inspection]`
- **Issue:** Unclamped `Natural'Value` allows spawning up to 256 tasks (~2 MiB default stack each).
- **Fix:** Cap worker count at `Max_Worker_Pool_Size = 64` and reject `--jobs > 64` at CLI argument parsing.

### [F-13] [MEDIUM] `Window_Proc` exception handler can raise across `Stdcall` ABI; `WM_CREATE` masks failure

- **Location:** [`src/gui/gui_main.adb#L1202-L1205`](../../src/gui/gui_main.adb#L1202-L1205), [`#L977-L1081`](../../src/gui/gui_main.adb#L977-L1081)
- **Dimension 1 / 6** | `[AdaLang-Verified: Function_Side_Effect, High x19]` + `[Static Inspection]`
- **Issue:** Calling `Set_Status` inside `when others` can allocate and raise across the Win32 `user32` C ABI, and `WM_CREATE` returns `0` even when control creation fails.
- **Fix:** Wrap fallback status updates in a non-raising `Safe_Set_Status` block, return `-1` on `WM_CREATE` failure, and factor state mutations into dedicated procedures (`Handle_Create`, `Handle_Destroy`) so `Function_Side_Effect` drops to `0`.

### [F-14] [LOW] Missing compile-time Win32 struct layout assertions & fixed dialog buffers

- **Location:** [`src/app/win32_unicode_api.ads`](../../src/app/win32_unicode_api.ads), [`src/gui/gui_main.adb#L1150-L1152`](../../src/gui/gui_main.adb#L1150-L1152)
- **Dimension 1** | `[Static Inspection]`
- **Fix:** Add `pragma Compile_Time_Error` x64 size checks (`OPENFILENAMEW`, `WNDCLASSEXW`, `MSG`, `BROWSEINFOW`) and query `DragQueryFileW` required buffer length dynamically before copying paths.

### [F-15] [LOW] `Reset_Curve` uses `in out` parameter mode despite full overwrite

- **Location:** [`src/core/bwg_parser.adb#L453`](../../src/core/bwg_parser.adb#L453)
- **Dimension 3** | `[GNATprove-Verified: flow warning "unused initial value of C" at 453:27]`
- **Fix:** Change parameter mode to `out Bwg_Curve` so GNATprove flow warnings drop to `0`.

### [F-16] [LOW] Unreachable defensive clamp in `Freq_To_Inc`

- **Location:** [`src/core/bwg_wav_synth.adb#L111-L112`](../../src/core/bwg_wav_synth.adb#L111-L112)
- **Dimension 5** | `[AdaLang-Verified: Constant_Condition, Medium]` + `--verify Unreachable`
- **Issue:** Maximum scaled frequency `20_000_000 * 2^32 / 44_100_000 ≈ 1.948e9 < 2_147_483_647`, making the clamp branch dead code.
- **Fix:** Replace the dead branch with a proved `pragma Assert (Tmp < 2_147_483_647);`.

### [F-17] [LOW] Static analyzer hygiene residue

- **Location:** `[AdaLang-Verified]` hits across `Unused_With_Clause` (x4), `Empty_Elsif_Body` (`gnaural_xml.adb#L113`), `Identical_Branches` (`gnaural_converter.adb#L494`), `Dead_Store` (x6), `Overwritten_Assignment` (`bwg_file_io.adb#L44`), and `Swappable_Parameters` (x27).
- **Fix:** Remove unused `with` clauses, merge duplicate branches, mark intentionally ignored outputs with scoped `pragma Unreferenced`, and introduce distinct parameter subtypes.

### [F-18] [LOW] `Scan_Presets` catalog vs. `Parse_V3_Preset` minimum-length mismatch

- **Location:** [`src/core/bwg_parser.adb#L1016-L1072`](../../src/core/bwg_parser.adb#L1016-L1072)
- **Dimension 5** | `[Static Inspection]`
- **Fix:** Reject active records with `Rec_Len < Min_Rec` consistently during catalog scanning.

### [F-19] [LOW / Informational] `Missing_Loop_Variant` on bounded `for` loops (x40)

- **Evidence:** `[AdaLang-Verified: Missing_Loop_Variant, Medium x40]` vs. `[GNATprove-Verified: Termination 40/40 proved]`. Bounded Ada `for` loops terminate by language construction, and all `while` loops already carry `Loop_Variant`. No code change required (and no baseline suppression permitted).

### [F-20] [LOW] Character encoding & file-dialog filter edge cases

- **Location:** `src/app/win32_unicode_api.adb#L55-L64` (`MB_ERR_INVALID_CHARS` flag needed for CP-1252 fallback), `src/app/bwg_app_common.adb#L117-L123` (ASCII-only lowercasing for UTF-8 path comparisons), and `src/gui/gui_main.adb#L596` (file filter typo `"*.bwg;*bwg"`).

---

## 4. GNATprove Risk & Proofability Forecast

| Tool / Pass | Result | Engineering Assessment |
| :--- | :--- | :--- |
| **GNATprove (`--level=2`)** | **1,252 checks (`216` flow, `1,036` SMT); `0` unproved, `0` justified** | Authoritative Silver AoRTE verification on `src/core/`. |
| **AdaLang `--verify` `Proved_Safe`** | `4,204 / 5,954` | Bounded scalar abstract interpretation corroborating GNATprove. |
| **AdaLang `--verify` `Unproved`** | `1,708` (`842` in `src/core/`) | Domain imprecision on nonlinear/quantified core VCs; 100% of core items are discharged by GNATprove. |
| **AdaLang `--verify` `Unsupported`** | `41` (`src/app/bwg_batch_pool.adb#L275-L283`) | `Ada.Containers` operations in `SPARK_Mode (Off)` boundary code. |
| **AdaLang `--verify` `Unreachable`** | `1` (`src/core/bwg_wav_synth.adb#L112`) | Dead defensive clamp (`F-16`), not a vacuous precondition. |
| **AdaLang `--verify` `Definite_Error`** | **0** | Zero bounded scalar errors detected. |

**Phase 2 Proof Engineering Forecast:**
1. **`Format_*` Non-Truncation (`Last < Buf'Last`):** Requires bounding worst-case XML character-escape expansion (`<= 7` bytes per byte via `&#NNNN;`) across 4,096-byte descriptions (`~31 KiB` worst case vs. `32,768`-byte buffer).
2. **`Eval_Curve` Interior Hull:** Nonlinear `(D * Num) / Den` interpolation may require a ghost lemma (`Lemma_Lerp_Bounded`) at `--level=3` if full interior hull bounds are targeted beyond endpoint contracts.
3. **Explicit `Depends` (`F-10`):** Low proof risk; flow-analysis only, watching large composite `in out` records to avoid stack temporaries.

---

## 5. Reproducible Verification Commands

Assuming `gprbuild`, `gnatprove` (including `libexec/spark/bin` solvers), and `adalang_analyzer` are available on `PATH`:

```powershell
# 1. Clean build & unit test suite
gprbuild -P bwg2gnaural.gpr -f
gprbuild -P tests/run_tests.gpr -f
./bin/test_bwg2gnaural.exe

# 2. Formal SPARK verification (Silver + functional contracts)
gnatprove -P bwg2gnaural.gpr -j0 --mode=all --level=2 --counterexamples=on --report=all

# 3. Third-party static & bounded verification passes
adalang_analyzer --recommended -P bwg2gnaural.gpr --format=json
adalang_analyzer --spark --verify -P bwg2gnaural.gpr --format=json
```