<img src="Gemini_Generated_Image.jpeg" alt="Logo" width="500">

# bwg2gnaural

A CLI tool and native Windows GUI application written in **Ada 2022 / SPARK 2014** for converting **BrainWave Generator** (`.bwg`) preset files into **Gnaural** (`.gnaural` XML) schedules or **16-bit 44.1 kHz stereo PCM WAV** (`.wav`) audio files.
Create with AI assistance (Gemini 4 Neon).

## What Was Done

This converter was developed to support interoperability with .bwg preset formats, and its generated schedules were cross-checked for compatibility with Gnaural (1.0.20110606):

- **BWG Binary Parser (`src/bwg_parser.ads`, `src/bwg_parser.adb`)**: Parses both v2 and v3 `.bwg` files, skips deleted tombstone records, scans multi-preset banks, and recovers from CRLF-stripped `.bwg` files (0x87-byte headers and text-corrupted descriptions).
- **Exact Curve Evaluation (`src/bwg_types.ads`, `src/bwg_curve_math.adb`)**: Reproduces `Bwgen.exe` curve interpolation using the extracted 21×21 `Shape_Table`, supporting non-linear segment shapes, split left/right carrier pitches, and amplitude modulation curves.
- **Gnaural Schedule Converter & XML Writer (`src/gnaural_converter.adb`, `src/gnaural_xml.adb`)**: Maps up to 10 binaural voices, noise tracks, and background audio references into `.gnaural` XML schedules, subdividing non-linear curve segments and optionally normalizing per-voice volumes to prevent multi-voice clipping.
- **Direct WAV Audio Synthesizer (`src/bwg_wav_synth.adb`, `src/bwg_file_io.adb`)**: Streams 44.1 kHz 16-bit stereo PCM `.wav` files in fixed-point arithmetic using a quarter-wave sine table, tone/noise AM LFOs, smoothed white/pink/brown noise synthesis, smooth fade-in/out envelopes, and automatic duration capping for continuous loops.
- **CLI & Native Win32 GUI (`src/main.adb`, `src/gui_main.adb`)**: Provides a command-line utility (`bwg2gnaural.exe`) and a standalone Win32 GUI (`bwg2gnaural_gui.exe`) with drag-and-drop support, preset inspection, and batch export.
- **SPARK Verification Core**: Core parsing, curve math, schedule conversion, XML formatting, and WAV synthesis packages are implemented under `SPARK_Mode (On)` with pre/postconditions and loop invariants (configured in `bwg2gnaural.gpr`).

---

## How to Use

Prebuilt Windows binaries are located in `bin/`:
- `bin/bwg2gnaural_gui.exe` — Windows GUI
- `bin/bwg2gnaural.exe` — Command-line tool

### GUI (`bwg2gnaural_gui.exe`)

1. Launch `bin/bwg2gnaural_gui.exe`.
2. Click **Add Files...** or drag and drop one or more `.bwg` files (or a folder) onto the window.
3. Select any preset in the **Presets** list to inspect its stages, duration, and description.
4. Adjust export options if needed:
   - **Normalize multi-voice volumes (prevents clipping)**: Enabled by default; scales voice volumes by active voice count.
   - **WAV cap (min)**: Defaults to `10` minutes (`0` = auto, using the natural duration up to the internal limit).
5. Export using the action buttons (or double-click a preset to export it as `.gnaural`):
   - **All -> Gnaural** / **All -> WAV**: Batch-converts all loaded presets next to their source files.
   - **All Gnaural to Folder...** / **All WAV to Folder...**: Batch-converts all loaded presets into a chosen directory.
   - **Selected -> Gnaural...** / **Selected -> WAV...**: Exports only the currently selected preset.
   - **Open Last Output**: Opens the most recently generated file in its associated application.

### CLI (`bwg2gnaural.exe`)

```text
bwg2gnaural <input.bwg> [output.gnaural | output.wav | output_dir] [options]
```

#### Options

| Option | Description |
| :--- | :--- |
| `--list` | List all presets in the `.bwg` file without converting |
| `--preset <N>` | Convert only preset `#N` (1-based index from `--list`) |
| `--all` | Convert all presets into the output directory |
| `--wav` | Export 16-bit 44.1 kHz stereo WAV audio (auto-enabled if output ends in `.wav`) |
| `--seconds <N>` | Maximum WAV duration in seconds (`0` = auto; caps continuous loops at 600s) |
| `--no-normalize` | Keep raw per-voice volumes (do not scale by voice count) |
| `--help`, `-h` | Show the help message |

#### Examples

List all presets in a `.bwg` file:
```powershell
.\bin\bwg2gnaural.exe input.bwg --list
```

Convert a single-preset file (or preset #2 from a multi-preset file) to `.gnaural`:
```powershell
.\bin\bwg2gnaural.exe input.bwg output.gnaural
.\bin\bwg2gnaural.exe bank.bwg --preset 2 preset2.gnaural
```

Render a preset directly to `.wav` (capped at 5 minutes):
```powershell
.\bin\bwg2gnaural.exe bank.bwg --preset 1 output.wav --seconds 300
```

Batch-convert all presets in a bank to a directory (`.gnaural` or `.wav`):
```powershell
.\bin\bwg2gnaural.exe bank.bwg out_gnaural --all
.\bin\bwg2gnaural.exe bank.bwg out_wav --all --wav
```

---

## Building from Source

Requires a GNAT Ada 2022 toolchain with `gprbuild` (Windows target for `gui_main.adb`).

```powershell
gprbuild -P bwg2gnaural.gpr
```

To run SPARK formal verification on the `SPARK_Mode (On)` packages:

```powershell
gnatprove -P bwg2gnaural.gpr
```

---

## License

This project is licensed under the **GNU General Public License v3.0 or later** (`GPL-3.0-or-later`). See the [GNU General Public License v3.0](https://www.gnu.org/licenses/gpl-3.0.html) for details.
