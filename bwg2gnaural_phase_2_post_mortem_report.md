# Phase 2 Post-Mortem & Verification Report: `bwg2gnaural`

> **Verification Case Study Context:** This report documents **Phase 2 (Verified Remediation)** following Phase 1 baseline auditing (`docs/audits/phase1-audit.md`). Scope **Option C** remediated all Critical, High, and core Medium/Low assurance findings (`F-01` through `F-10`, `F-12`, `F-13`, `F-15` through `F-17`), while intentionally deferring non-blocking type/UI polish items (`F-11`, `F-14`, `F-18`, `F-19`, `F-20`). Zero findings were masked via baseline exclusions, disabled analyzer rules, or `pragma Annotate`.

## Executive Remediation Delta

| Verification Gate | Phase 1 (Before) | Phase 2 (After) | Delta |
| :--- | :--- | :--- | :--- |
| **GNATprove Total Checks (`--level=2 --warnings=error`)** | `1,252 / 1,252` (`1` warning) | **1,419 / 1,419 (`0` warnings, `0` unproved)** | **+167 proved checks** |
| **GNATprove Explicit Flow Dependencies (`Depends`)** | `0` (synthesized only) | **41 / 41 proved** (`58/58` Data Dependencies) | **+41 proved specs** |
| **GNATprove Functional Contracts (Gold `Pre`/`Post`)** | `180` proved | **190 / 190 proved** (`189` assertions) | **+10 Gold contracts** |
| **AdaLang Analyzer (`--recommended` High Findings)** | `21` High (`62` total) | **0 High** (`21` Medium, `0` Low, `0` baselined) | **−21 High (100% cleared)** |
| **AdaLang Analyzer (`--spark --verify` Core Hits)** | `81` (`40` missing `Depends`) | **39** (`0` missing `Depends`; only `for`-loop variants) | **−42 core diagnostics** |
| **Binary Exploit Mitigation (`__enable_execute_stack`)** | Present (stack trampoline) | **Absent (`0` matches)** + `No_Implicit_Dynamic_Code` | **DEP / CET / ACG clean** |
| **Compiler & Unit Test Gate (`-gnatwa -gnatwe -gnatVa`)** | `57 / 57` tests (`-gnatwC` active) | **60 / 60 tests passed** (`0` warnings under `-gnatwe`) | **+3 fault/race tests** |
| **Internal 7-Dimension Regression Index** | `71 / 100` (`NEEDS REWORK`) | **90 / 100 (`PASS — High Assurance`)** | **+19 points** |

---

## 1. Re-Scored Rubric & Analyzer Diffs

### Re-Scored 7-Dimension Internal Regression Index

| # | Dimension | Before | After | Remaining Deductions | Post-Remediation Justification |
| :--- | :--- | :---: | :---: | :--- | :--- |
| 1 | **SPARK Subset & Boundary Integrity** | 12 / 15 | **14 / 15** | `F-14` (−1, deferred) | `F-03` & `F-13` fixed: GUI refactored into library-level [`src/gui/gui_app.ads`](../../src/gui/gui_app.ads) / [`src/gui/gui_app.adb`](../../src/gui/gui_app.adb) using standard `Window_Proc'Access` and `G_Listener'Access`; `No_Implicit_Dynamic_Code` enforced in [`gnat.adc`](../../gnat.adc); `__enable_execute_stack` verified absent from `bwg2gnaural_gui.exe`. |
| 2 | **Strong Typing & Domain Modeling** | 12 / 15 | **12 / 15** | `F-11` (−3, deferred) | `F-11` predicates deferred per scope selection. Added `Name_Length` parameter typing, `Voice_Term_T` mixer accumulator subtype, and structured GUI bounds/stats records. |
| 3 | **Data & Information Flow (Bronze)** | 13 / 15 | **15 / 15** | None (0) | `F-10` & `F-15` fixed: explicit `Depends` added to every subprogram in `src/core/` (`0` core `Missing_Depends_Contract`, `0` `Depends_Contract_Mismatch`); `Reset_Curve` changed to `out Bwg_Curve`; GNATprove proved `58/58` data + `41/41` flow dependencies with `0` warnings. |
| 4 | **AoRTE & Proof Readiness (Silver)** | 17 / 20 | **19 / 20** | `SPARK_Mode (Off)` TCB (−1) | `F-08` & `F-06` fixed: `1,419/1,419` core checks proved by GNATprove (`0` `Definite_Error` in AdaLang); I/O handlers narrowed to `Ada.IO_Exceptions` with error messages propagated and `Storage_Error`/`Program_Error` re-raised. |
| 5 | **Contracts & Ghost Verification (Gold)** | 7 / 15 | **12 / 15** | `F-18` (−1, deferred), interior hull/sum (−2) | `F-04` & `F-16` fixed: proved parser forward progress (`Next_Offset > Offset`), quantified `Scan_Presets` catalog validity, `Curve_Has_Nonzero` existential equivalence, `Eval_Curve` endpoint/clamp contracts, quantified `Convert_Preset` voice/entry invariants, and strict non-truncation (`Last < Max_*_Chunk`) across all `Gnaural_Xml.Format_*` procedures (`190/190` functional contracts proved). |
| 6 | **Concurrency, Real-Time & Resource Safety** | 4 / 10 | **9 / 10** | No static stack proof (−1) | `F-01`, `F-02`, `F-05`, `F-06`, `F-07`, `F-12` fixed: case-insensitive path deduplication + unique per-job `.bwgtmp` files, `MoveFileExW` atomic commit, `Limited_Controlled` `Dir_Lock_Guard` RAII mutex release, partial-spawn rollback in `Start_Batch`, idempotent `Complete_Worker_Exit` + `Safe_Notify`, `Ada.Real_Time` join deadlines, and `Max_Worker_Pool_Size = 64`. |
| 7 | **Idiomatic Ada & Build/Prover Hygiene** | 6 / 10 | **9 / 10** | Residual `F-17` / `F-20` (−1) | `F-09` & `F-17` fixed: [`gnat.adc`](../../gnat.adc) wired into both `.gpr` files; `-gnatwe` and `-gnatVa` enabled; `-gnatwC` removed; `--warnings=error` enabled for `gnatprove`; all `Unused_With_Clause`, `Empty_Elsif_Body`, `Identical_Branches`, and `Overwritten_Assignment` hits eliminated. |
| | **Total** | **71 / 100** | **90 / 100** | | **PASS — High Assurance** |

---

### AdaLang Analyzer Diff (Before → After)

> **Anti-Gaming Verification:** Zero findings were suppressed via `--baseline`, disabled rules, or config exclusions (`baselineMatches: 0 -> 0` across all passes). Project file count increased `21 -> 23` solely from extracting library-level `gui_app.ads` and `gui_app.adb` out of `gui_main.adb`.

#### Pass 1: `adalang_analyzer --recommended -P bwg2gnaural.gpr`

| Metric / Rule | Severity | Before | After | Delta | Notes |
| :--- | :--- | ---: | ---: | ---: | :--- |
| **Total Diagnostics** | All | **62** | **21** | **−41** | `baselineMatches: 0 -> 0` |
| **Critical** | Critical | 0 | 0 | 0 | — |
| **High** | High | **21** | **0** | **−21** | **100% of High findings eliminated** |
| **Medium** | Medium | 36 | 21 | −15 | Remaining: 16 `Swappable_Parameters`, 3 `Unclosed_File_Handle` (interprocedural `Safe_Close` helper), 2 `Dead_Store` |
| **Low** | Low | **5** | **0** | **−5** | **100% of Low findings eliminated** |
| `Function_Side_Effect` | High | 19 | 0 | −19 | `Window_Proc` delegates state updates to procedures (`F-13`) |
| `Uninitialized_Output` | High | 1 | 0 | −1 | `Ensure_Dir_Exists` initializes `Ok := False` & guards mutex (`F-02`) |
| `Exception_Swallowed` | High | 1 | 0 | −1 | `Try_Delete_File` narrowed to `Ada.IO_Exceptions` (`F-08`) |
| `Swappable_Parameters` | Medium | 27 | 16 | −11 | Grouped GUI bounds/stats records & `Name_Length` subtype (`F-17`) |
| `Dead_Store` | Medium | 6 | 2 | −4 | All 6 ignored `out` params cleaned; 2 defensive fault-flag stores remain |
| `Overwritten_Assignment` | Medium | 1 | 0 | −1 | `Commit_Temp_File` refactored around `MoveFileExW` (`F-07`, `F-17`) |
| `Identical_Branches` | Medium | 1 | 0 | −1 | Merged `Single_Stg or else St.Repeat_Count = 0` (`F-17`) |
| `Unclosed_File_Handle` | Medium | 1 | 3 | +2 | Interprocedural false positive from factoring cleanup into `Safe_Close` (`src/app/bwg_file_io.adb#L145`) |
| `Unused_With_Clause` | Low | 4 | 0 | −4 | Removed redundant `Interfaces` imports (`F-17`) |
| `Empty_Elsif_Body` | Low | 1 | 0 | −1 | Guarded CR normalization cleanly (`Pos /= 13`) (`F-17`) |

#### Pass 2: `adalang_analyzer --spark --verify -P bwg2gnaural.gpr` (with CVC5/Z3 solvers)

| Metric / Outcome | Scope | Before | After | Delta | Notes |
| :--- | :--- | ---: | ---: | ---: | :--- |
| **Total Diagnostics** | Whole project | **171** | **125** | **−46** | `High: 38 -> 19`, `Medium: 131 -> 102`, `Low: 2 -> 4` |
| **Core Diagnostics (`src/core/`)** | `SPARK_Mode (On)` | **81** | **39** | **−42** | **Only informational `F-19` (`Missing_Loop_Variant` x39 on bounded `for` loops) remains in core** |
| Core `Missing_Depends_Contract` | `src/core/` | 40 | **0** | **−40** | Every core procedure now carries verified `Depends` (`F-10`) |
| Core `Depends_Contract_Mismatch` | `src/core/` | 0 | **0** | 0 | Exact flow agreement between AdaLang and GNATprove |
| Core `Constant_Condition` | `src/core/` | 1 | **0** | −1 | Dead clamp in `Freq_To_Inc` replaced by proved `Assert` (`F-16`) |
| `No_Unchecked_Access` | Project | 4 | 3 | −1 | `G_Listener'Unchecked_Access` replaced by `G_Listener'Access` (`F-03`) |
| `--verify` `Definite_Error` | Project | **0** | **0** | 0 | Zero bounded scalar errors |
| `--verify` `Proved_Safe` | Project (Core) | 4,204 (3,402) | **4,583 (3,670)** | **+379 (+268)** | Corroborated on core by `[GNATprove-Verified]` |
| `--verify` `Unproved` | Project (Core) | 1,708 (842) | 1,843 (934) | +135 (+92) | Added quantified Gold VCs; 100% of core VCs proved by GNATprove |
| `--verify` `Unreachable` | Project | 1 | **0** | **−1** | Dead branch at `src/core/bwg_wav_synth.adb#L112` removed (`F-16`) |
| `--verify` `Unsupported` | Project | 41 | **31** | **−10** | Remaining 31 reside in `SPARK_Mode (Off)` `bwg_batch_pool.adb` (`Ada.Containers`) |

---

### Finding Disposition Table

| Finding ID | Severity | Status | Verification Evidence |
| :--- | :--- | :--- | :--- |
| **F-01** | CRITICAL | **Fixed** | `[GPRbuild-Verified]` + `-gnata` Test #58 (`Deduplicate_Output_Path` case-insensitive collision check) + unique `.j<JobId>_<Seq>.bwgtmp` in [`src/app/bwg_file_io.adb#L69-L77`](../../src/app/bwg_file_io.adb#L69-L77). |
| **F-02** | HIGH | **Fixed** | `[AdaLang-Verified: Uninitialized_Output 1 -> 0]` + `-gnata` Test #59 (`Ensure_Dir_Exists` repeated `Name_Error` + valid dir check) via RAII `Dir_Lock_Guard` in [`src/app/bwg_batch_pool.adb#L50-L100`](../../src/app/bwg_batch_pool.adb#L50-L100). |
| **F-03** | HIGH | **Fixed** | `[GPRbuild-Verified]` under `pragma Restrictions (No_Implicit_Dynamic_Code)` in [`gnat.adc`](../../gnat.adc) + binary symbol check confirming `0` matches for `__enable_execute_stack` in `bwg2gnaural_gui.exe`. |
| **F-04** | HIGH | **Fixed** | `[GNATprove-Verified: 190/190 Functional Contracts proved]` across [`src/core/bwg_parser.ads`](../../src/core/bwg_parser.ads), [`src/core/bwg_curve_math.ads`](../../src/core/bwg_curve_math.ads), [`src/core/gnaural_converter.ads`](../../src/core/gnaural_converter.ads), [`src/core/gnaural_xml.ads`](../../src/core/gnaural_xml.ads), and [`src/core/bwg_wav_synth.ads`](../../src/core/bwg_wav_synth.ads). |
| **F-05** | HIGH | **Fixed** | `[GPRbuild-Verified]` + `[Static Inspection]`: `Start_Batch` ([`src/app/bwg_batch_pool.adb#L379-L407`](../../src/app/bwg_batch_pool.adb#L379-L407)) rolls back partial worker spawns via `Request_Cancel`, `Adjust_Spawned_Workers`, and `Wait_And_Destroy`. |
| **F-06** | MEDIUM | **Fixed** | `-gnata` Test #60 (`Raising_Listener` fault injection completes without hang) + `Ada.Real_Time` bounded join deadlines in [`src/app/bwg_batch_pool.adb#L418-L473`](../../src/app/bwg_batch_pool.adb#L418-L473) and early UI batch reclamation in [`src/gui/gui_app.adb#L534-L546`](../../src/gui/gui_app.adb#L534-L546). |
| **F-07** | MEDIUM | **Fixed** | `-gnata` Test #60 (4 concurrent atomic overwrites via `MoveFileExW`) in [`src/app/bwg_file_io.adb#L160-L188`](../../src/app/bwg_file_io.adb#L160-L188). |
| **F-08** | MEDIUM | **Fixed** | `[AdaLang-Verified: Exception_Swallowed 1 -> 0]`; `bwg_file_io.adb` catches specific `Ada.IO_Exceptions`, populates `Err_Msg`, and re-raises non-I/O faults. |
| **F-09** | MEDIUM | **Fixed** | `[GPRbuild-Verified]` & `[GNATprove-Verified]`: added [`gnat.adc`](../../gnat.adc), `-gnatwe`, `-gnatVa`, `--warnings=error`, and removed `-gnatwC` in [`bwg2gnaural.gpr`](../../bwg2gnaural.gpr) and [`tests/run_tests.gpr`](../../tests/run_tests.gpr). |
| **F-10** | MEDIUM | **Fixed** | `[GNATprove-Verified: 41/41 Flow Dependencies proved]` + `[AdaLang-Verified: core Missing_Depends_Contract 40 -> 0]`. |
| **F-11** | MEDIUM | **Deferred** | Deferred per Option C scope (procedural invariants remain intact and Silver-proved). |
| **F-12** | MEDIUM | **Fixed** | CLI validation check (`--jobs 65` exits with code `1` and max-64 usage error) + `Start_Batch` cap at `Max_Worker_Pool_Size = 64` ([`src/app/bwg_app_common.ads#L8`](../../src/app/bwg_app_common.ads#L8)). |
| **F-13** | MEDIUM | **Fixed** | `[AdaLang-Verified: Function_Side_Effect 19 -> 0]` + `Safe_Set_Status` ABI exception barrier + `WM_CREATE` `-1` failure return in [`src/gui/gui_app.adb#L1345-L1388`](../../src/gui/gui_app.adb#L1345-L1388). |
| **F-14** | LOW | **Partial / Deferred** | Struct assertions deferred per Option C; dynamic `DragQueryFileW` length query fixed in [`src/gui/gui_app.adb#L1278-L1293`](../../src/gui/gui_app.adb#L1278-L1293). |
| **F-15** | LOW | **Fixed** | `[GNATprove-Verified: 0 flow warnings]`; `Reset_Curve` changed to `out Bwg_Curve` ([`src/core/bwg_parser.adb#L463`](../../src/core/bwg_parser.adb#L463)). |
| **F-16** | LOW | **Fixed** | `[AdaLang-Verified: Constant_Condition 1 -> 0, Unreachable 1 -> 0]` + `[GNATprove-Verified]` assertion at [`src/core/bwg_wav_synth.adb#L109`](../../src/core/bwg_wav_synth.adb#L109). |
| **F-17** | LOW | **Fixed (Core)** | `[AdaLang-Verified]`: `Unused_With_Clause 4 -> 0`, `Empty_Elsif_Body 1 -> 0`, `Identical_Branches 1 -> 0`, `Overwritten_Assignment 1 -> 0`, `Dead_Store 6 -> 2`, `Swappable_Parameters 27 -> 16`. |
| **F-18..F-19** | LOW | **Deferred** | Deferred per Option C (`41/41` termination checks proved by GNATprove). |
| **F-20** | LOW | **Partial / Deferred** | Fixed UTF-8 corruption in `Paths_Equal_Windows` (`Lower_Ascii`) and `"*.bwg"` file-dialog filter typo. |

---

## 2. Contract Integrity & Anti-Gaming Disclosure

- **Zero weakened public contracts, zero vacuous preconditions (`Pre => False`), zero `pragma Annotate (GNATprove, ...)`, zero `pragma Assume`, zero `pragma Suppress`, and zero disabled AdaLang Analyzer rules or baseline exclusions.**
- `SPARK_Mode (Off)` file count changed from 10 to 12 solely because monolithic `src/gui/gui_main.adb` (`SPARK_Mode (Off)`, 1,283 lines) was split into `src/gui/gui_app.ads`, `src/gui/gui_app.adb`, and a 9-line `src/gui/gui_main.adb` entry wrapper to eliminate the nested `Window_Proc` stack trampoline (`F-03`). Zero units were moved out of `SPARK_Mode (On)`.

| Location | Construct Changed | Before → After | Soundness Justification |
| :--- | :--- | :--- | :--- |
| [`src/core/bwg_curve_math.ads#L10-L49`](../../src/core/bwg_curve_math.ads#L10-L49) | Public `Post` on `Eval_Curve`, `Curve_Has_Nonzero`, `Clamp_*` | None → exact endpoint, clamp, and existential quantifier postconditions | Pure specification strengthening; callers unchanged (`Pre` untouched). |
| [`src/core/bwg_parser.ads#L13-L61`](../../src/core/bwg_parser.ads#L13-L61) | Public `Depends` & `Post` on `Parse_Header`, `Scan_Presets`, `Parse_Preset` | Partial `Post` / no `Depends` → explicit `Depends`, `Crlf_Stripped` equivalence, quantified catalog bounds, and `Next_Offset > Offset` progress | Pure specification strengthening; callers unchanged (`Pre` untouched). |
| [`src/core/bwg_parser.adb#L70-L76`](../../src/core/bwg_parser.adb#L70-L76) | Private `Read_CString_Name` parameter `Max_Raw` | `Natural` → `Name_Length` (`0 .. 255`) | Internal helper only; all 3 call sites pass literal `255` (non-vacuous and proved). |
| [`src/core/bwg_parser.adb#L463`](../../src/core/bwg_parser.adb#L463) | Private `Reset_Curve` mode & `Depends` | `in out Bwg_Curve` → `out Bwg_Curve` (`Depends => (C => null)`) | Eliminates false input dependency (`F-15`). |
| [`src/core/gnaural_converter.ads#L17-L42`](../../src/core/gnaural_converter.ads#L17-L42) | Public `Depends` & `Post` on `Convert_Preset`, `Preset_Duration_Ms` | Basic `Post` → explicit `Depends` + quantified `Voices (V).Id = V - 1` and `Entry_Count <= Max_Entries_Per_Voice` | Pure specification strengthening; callers unchanged. |
| [`src/core/gnaural_xml.ads#L24-L75`](../../src/core/gnaural_xml.ads#L24-L75) | Public `Depends` & `Post` on `Format_*`, `Sanitize_Filename` | `Last <= Buf'Last` / none → explicit `Depends` and strict `Last > 0 and then Last < Max_*_Chunk` | Proves absence of silent buffer-full XML truncation (`F-04`). |
| [`src/core/gnaural_xml.adb#L44-L160`](../../src/core/gnaural_xml.adb#L44-L160) | Private `Append_Str` / `Append_Xml_Escaped` `Pre` & `Post` | Unstated length → `S'Length <= 4_096` (`Max_Desc_Len`) + bounded growth `Post` | Internal helpers only; all callers pass bounded literals/fields `<= 4_096`, proved at every call site. |
| [`src/core/bwg_wav_synth.ads#L81-L125`](../../src/core/bwg_wav_synth.ads#L81-L125) | Public `Depends` & `Post` on `Plan_Wav_Render`, `Init_Synth`, `Render_Wav_Chunk` | Basic `Post` → explicit `Depends`, `Plan.Num_Stages = Preset.Num_Stages`, monotonic `Frame_Pos`, and EOF `Byte_Count = 0` | Pure specification strengthening; callers unchanged. |
| [`src/app/bwg_file_io.adb#L22-L46`](../../src/app/bwg_file_io.adb#L22-L46) | `SPARK_Mode (Off)` Win32 FFI (`MoveFileExW`) | `Delete_File` + `Rename` → Win32 `MoveFileExW` | Added inside existing `SPARK_Mode (Off)` I/O module for atomic file commit (`F-07`). |
| [`src/gui/gui_app.ads`](../../src/gui/gui_app.ads) / [`src/gui/gui_app.adb`](../../src/gui/gui_app.adb) | Library-level GUI package extracted from `gui_main.adb` | Nested `Window_Proc` → library-level package + 9-line `Gui_Main` | Eliminates `'Unrestricted_Access` stack trampoline (`F-03`); SPARK boundary unchanged. |

---

## 3. Root-Cause Analysis (5 Whys by Defect Class)

### Class 1: Unverified Concurrency & Shared-Filesystem Failure Paths (`[F-01, F-02, F-05, F-06, F-07, F-12]`)
- **Why It Happened:** Parallel batch execution (`Bwg_Batch_Pool`) was layered onto a single-threaded exporter without modeling filesystem namespace collisions (case-insensitive output paths and shared `.bwgtmp` suffixes) or secondary exceptions inside lock, spawn, and cleanup scopes.
- **Why It Wasn't Caught Earlier:** All concurrency code lives in `SPARK_Mode (Off)`, baseline unit tests only exercised distinct `job_01..job_06` sunny-day inputs, and no fault-injection tests (`Name_Error` paths, raising listeners, colliding preset titles) existed.

### Class 2: Nested Foreign-Callback Accessibility & ABI Boundary Leaks (`[F-03, F-13]`)
- **Why It Happened:** `Gui_Main` was structured as a single large procedure with local state (`G_*`) and a nested `Stdcall` `Window_Proc`. Because standard Ada `'Access` rejects passing nested subprograms to C callback pointers (`WNDPROC`), `'Unrestricted_Access` was used—silently emitting an executable-stack trampoline (`__enable_execute_stack`)—while `Set_Status` allocated strings inside `Window_Proc`'s outer `when others` guard.
- **Why It Wasn't Caught Earlier:** `pragma Restrictions (No_Implicit_Dynamic_Code)` was absent, and binary symbol checks were not part of CI verification.

### Class 3: AoRTE-Only Specs & Implicit Flow Contracts (`[F-04, F-10, F-15, F-16]`)
- **Why It Happened:** Core `.ads` specs were authored primarily to discharge Silver runtime checks (`Index_Check`, `Overflow_Check`) rather than caller-facing functional guarantees (forward progress, non-truncation), while relying on synthesized flow dependencies.
- **Why It Wasn't Caught Earlier:** `gnatprove` synthesizes dependencies when `Depends` is omitted, `--warnings=error` was missing from `package Prove`, and `-gnatwC` suppressed constant-condition warnings (`F-16`).

### Class 4: Permissive Build Switches & Broad Exception Masking (`[F-08, F-09, F-17]`)
- **Why It Happened:** `-gnatwC` was used to quiet defensive-clamp warnings, `-gnatwe` and `-gnatVa` were omitted, and `Bwg_File_IO` used catch-all `when others` blocks returning a bare `Boolean`.

---

## 4. Proof & Verification Engineering Lessons

### Lesson 1: Proving Absence of Silent XML Truncation (`Gnaural_Xml.Format_*`, `[F-04]`)
- **Blocker:** `Append_Char` saturates silently when `Last = Buf'Last`. Proving `Last < Max_Xml_Chunk` (`32,768`) on `Format_Schedule_Header` required bounding worst-case character-escape growth across 4,096-byte descriptions and fixed-point formatting. An initial bound on `Format_Scaled` (`Last <= Last'Old + 25`) timed out because `'-'` (`1`) + 20-digit `I64` whole part (`20`) + `'.'` (`1`) + 4 fractional digits (`4`) equals **26** characters worst-case.
- **Winning Pattern:** Factored numeric XML character references into a dedicated 4-digit `Append_Xml_Code_Point` (`Code <= 9_999`, `<= 7` bytes `&#NNNN;`) so `Append_Xml_Escaped` obeys `Loop_Invariant: Last <= Last'Loop_Entry + (I - S'First) * 7`, and tightened `Format_Scaled` to `+ 26`. CVC5 and Z3 discharged `Last < 32,768` and `Last < 256` cleanly at `--level=2`.

### Lesson 2: Large Composite Initialization vs. Stack Budget (`Reset_Preset`, `[F-10]`)
- **Blocker:** Switching `Reset_Preset (P : in out Bwg_Preset)` (~3 MiB record) to mode `out` caused GNATprove flow errors on loop-by-loop field resets unless written as a full aggregate (`P := (others => <>)`), which risks multi-megabyte stack temporaries.
- **Winning Pattern:** Retained heap-allocated per-worker `in out Bwg_Preset` buffers with explicit self-dependencies `Depends => (P => P)`, achieving `0` flow warnings and `O(1)` stack overhead.

### Lesson 3: Unconstrained `out` Array Bounds in `Depends` & Nonlinear Mixer Subtypes (`Render_Wav_Chunk`, `[F-10]`)
- **Winning Pattern:** Per SPARK RM 6.1.5, an unconstrained `out` array's bounds (`Buffer'First`, `Buffer'Last`) act as inputs; keeping `Buffer : out Byte_Array` with `Depends => (Buffer => (Preset, Plan, State, Buffer), ...)` satisfied full initialization and flow checks with `0` warnings. Introducing `subtype Voice_Term_T is I64 range -327_670_000 .. 327_670_000;` factored nonlinear sample-gain multiplications out of the 3-deep mixer loop VC.

### Lesson 4: Eliminating `-gnatwc` Tautologies Under `-gnatwe` (`[F-09]`)
- **Winning Pattern:** Removing `-gnatwC` under `-gnatwe` flagged 9 tautological `Loop_Invariant` clauses repeating static subtype bounds (e.g., `I >= S'First` on `for I in S'Range`). Constrained subtypes carry static bounds automatically; `Loop_Invariant` should express only dynamic loop-carried relationships.

---

## 5. Permanent Shift-Left Guardrails

### Toolchain & CI Gate Configuration

- **Partition-Wide [`gnat.adc`](../../gnat.adc):**
  ```ada
  pragma Detect_Blocking;
  pragma Restrictions (No_Implicit_Dynamic_Code);
  pragma Restrictions (No_Anonymous_Allocators);
  ```
- **Compiler & Prover Switches ([`bwg2gnaural.gpr`](../../bwg2gnaural.gpr)):**
  ```ada
  package Compiler is
     for Default_Switches ("Ada") use
       ("-gnat2022", "-O2", "-gnata", "-gnatwa", "-gnatwe", "-gnatVa", "-gnatw.X", "-fstack-check");
  end Compiler;

  package Prove is
     for Proof_Switches ("Ada") use
       ("--level=2", "--timeout=30", "--checks-as-errors=on", "--warnings=error");
  end Prove;
  ```
- **Sequential CI Gate Commands** *(run solver portfolios sequentially so SMT threads do not contend for CPU)*:
  ```powershell
  gprbuild -P bwg2gnaural.gpr -f
  gprbuild -P tests/run_tests.gpr -f
  ./bin/test_bwg2gnaural.exe
  gnatprove -P bwg2gnaural.gpr -j0 --mode=all --level=2 --counterexamples=on --checks-as-errors=on --warnings=error
  adalang_analyzer --recommended -P bwg2gnaural.gpr --format=json
  adalang_analyzer --spark --verify -P bwg2gnaural.gpr --format=json
  ```

### Reusable High-Assurance Patterns Extracted
1. **RAII Lock Guard over Passive Protected Mutex (`src/app/bwg_batch_pool.adb#L50-L80`):** Wrap `Mutex.Acquire` in a `Limited_Controlled` guard whose `Finalize` releases the lock whenever `Held = True`, guaranteeing deadlock freedom across exception paths without running blocking I/O inside a protected action.
2. **Trampoline-Free Win32 Callback Package (`src/gui/gui_app.adb#L1345-L1404`):** Place `Convention => Stdcall` callbacks at library level under `No_Implicit_Dynamic_Code`, delegate state mutations to procedures, and isolate `when others` status reporting inside a non-raising guard.
3. **Collision-Proof Atomic File Commit (`src/app/bwg_file_io.adb#L48-L77`, `#L160-L188`):** Combine case-insensitive output-path deduplication with per-job temp names (`.j<JobId>_<Seq>.bwgtmp`) and Win32 `MoveFileExW (MOVEFILE_REPLACE_EXISTING or MOVEFILE_WRITE_THROUGH)`.

---

## 6. Residual Risk & Next Verification Steps

| Residual Item | Scope / Source | Next Action to Close |
| :--- | :--- | :--- |
| **Deferred Hygiene Items (`F-11`, `F-14`, `F-18`, `F-20`)** | Option C scope boundary | Add `Compile_Time_Error` x64 Win32 struct size assertions in `win32_unicode_api.ads`, `Header_Size_T` / `Repeat_T` subtypes in `bwg_types.ads`, and `Rec_Len < U32 (Min_Rec)` rejection in `Scan_Presets`. |
| **Non-Core `SPARK_Mode (Off)` Boundary (`src/app`, `src/cli`, `src/gui`)** | Win32 FFI, tasking, `Ada.Containers` | Pass `--gnatprove-log` to `adalang_analyzer --verify` in CI to cross-correlate proved core obligations automatically, and expand GUI/worker fault-injection tests. |
| **Interior Convex-Hull & Duration-Sum Gold Proofs** | `Bwg_Curve_Math`, `Gnaural_Converter` | Author ghost `Lemma_Lerp_Bounded` and partial-sum ghost functions under `--level=3`. |
| **Static Stack-Usage Audit** | Task & main stack frames | Compile with `-fstack-usage` (or `GNATstack`) to bound worst-case stack frames against the 2 MiB `Batch_Worker` `Storage_Size`. |