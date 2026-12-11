$ErrorActionPreference = "Stop"

# Locate Alire-managed GNAT / GPRbuild / GNATprove if not already on PATH
$alireRoot = Join-Path $env:LOCALAPPDATA "alire\cache"
if (Test-Path $alireRoot) {
    $extraBins = @(
        (Get-ChildItem (Join-Path $alireRoot "toolchains\gnat_native_*\bin") -Directory -ErrorAction SilentlyContinue | Select-Object -First 1 -ExpandProperty FullName),
        (Get-ChildItem (Join-Path $alireRoot "toolchains\gprbuild_*\bin") -Directory -ErrorAction SilentlyContinue | Select-Object -First 1 -ExpandProperty FullName),
        (Get-ChildItem (Join-Path $alireRoot "releases\gnatprove_*\bin") -Directory -ErrorAction SilentlyContinue | Select-Object -First 1 -ExpandProperty FullName)
    ) | Where-Object { $_ }
    if ($extraBins.Count -gt 0) {
        $env:PATH = ($extraBins -join ";") + ";" + $env:PATH
    }
}

$skillScripts = "C:\Users\V\.gemini\config\skills\ada-spark-engineer\scripts"

Write-Host "=== [1/4] SPARK Precheck ==="
if (Test-Path (Join-Path $skillScripts "spark_precheck.py")) {
    uv run (Join-Path $skillScripts "spark_precheck.py") src tests --strict-imports
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
}

Write-Host "=== [2/4] Build CLI, GUI, and -gnata Test Suite ==="
gprbuild -P bwg2gnaural.gpr -q
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

gprbuild -P tests/run_tests.gpr -q
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

Write-Host "=== [3/4] Execute -gnata Test Suite ==="
& ".\bin\test_bwg2gnaural.exe"
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

Write-Host "=== [4/4] SPARK Boundary Audit & Formal Proof ==="
if (Test-Path (Join-Path $skillScripts "spark_boundary_audit.py")) {
    uv run (Join-Path $skillScripts "spark_boundary_audit.py") src --fail-on-warnings
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
}

gnatprove -P bwg2gnaural.gpr -j0 --mode=prove --level=2 --timeout=15 --checks-as-errors=on --report=fail `
    -u bwg_types.ads bwg_curve_math.adb bwg_parser.adb gnaural_converter.adb gnaural_xml.adb bwg_wav_synth.adb
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

Write-Host "ALL VERIFICATION GATES PASSED."
