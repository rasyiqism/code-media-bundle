# Detect basic PC specs and installed tools (Windows PowerShell).
# Usage: powershell -ExecutionPolicy Bypass -File .\scripts\detect_specs.ps1

Write-Host "== OS =="
try {
  Get-CimInstance Win32_OperatingSystem | Select-Object Caption, Version, OSArchitecture | Format-List
} catch { Write-Host "(unable to query OS)" }

Write-Host "== CPU =="
try {
  Get-CimInstance Win32_Processor | Select-Object Name, NumberOfCores, NumberOfLogicalProcessors | Format-List
} catch { Write-Host "(unable to query CPU)" }

Write-Host "== RAM =="
$ramGb = $null
try {
  $ram = (Get-CimInstance Win32_ComputerSystem).TotalPhysicalMemory
  $ramGb = [int]([math]::Round($ram/1GB))
  "{0:N1} GB" -f ($ram/1GB)
} catch { Write-Host "(unable to query RAM)" }

Write-Host "== GPU =="
$gpuNames = @()
try {
  $gpus = Get-CimInstance Win32_VideoController
  $gpus | Select-Object Name, AdapterRAM | Format-List
  $gpuNames = @($gpus | ForEach-Object { $_.Name })
} catch { Write-Host "(unable to query GPU)" }

Write-Host "== Disk free (cwd) =="
try {
  $drive = (Get-Location).Path.Substring(0,1)
  $d = Get-PSDrive -Name $drive
  $d | Select-Object Used,Free | Format-List
  $diskFreeGb = [int]([math]::Floor($d.Free/1GB))
} catch { $diskFreeGb = $null }

Write-Host "== Installed tools =="
$cmds = @('node','npm','pnpm','yarn','python','python3','ffmpeg','ffprobe','blender','godot4','godot','cargo','rustc','go','uv','uvx','npx','auto-editor','whisper')
foreach ($c in $cmds) {
  $p = Get-Command $c -ErrorAction SilentlyContinue
  if ($p) { "{0,-10} {1}" -f $c, $p.Source }
}

Write-Host "== Auto recommendation =="
$hasNode = [bool](Get-Command node -ErrorAction SilentlyContinue)
$hasFfmpeg = [bool](Get-Command ffmpeg -ErrorAction SilentlyContinue)
$hasBlender = [bool](Get-Command blender -ErrorAction SilentlyContinue)
$hasGodot = [bool]((Get-Command godot4 -ErrorAction SilentlyContinue) -or (Get-Command godot -ErrorAction SilentlyContinue))
$hasPy = [bool]((Get-Command python -ErrorAction SilentlyContinue) -or (Get-Command python3 -ErrorAction SilentlyContinue))
$hasRust = [bool]((Get-Command cargo -ErrorAction SilentlyContinue) -or (Get-Command rustc -ErrorAction SilentlyContinue))
$hasUv = [bool]((Get-Command uvx -ErrorAction SilentlyContinue) -or (Get-Command uv -ErrorAction SilentlyContinue))
$hasAutoEditor = [bool](Get-Command auto-editor -ErrorAction SilentlyContinue)
$hasWhisper = [bool](Get-Command whisper -ErrorAction SilentlyContinue)
$hasDiscreteGpu = $false
foreach ($n in $gpuNames) {
  if ($n -match 'NVIDIA|AMD|Radeon|RTX|GTX|RX ') { $hasDiscreteGpu = $true }
}

$tier = 'mid'
if ($null -ne $ramGb -and $ramGb -le 8 -and -not $hasDiscreteGpu) { $tier = 'low' }
if ($null -ne $ramGb -and $ramGb -ge 32 -and $hasDiscreteGpu) { $tier = 'high' }

"tier: $tier (heuristic)"
"node=$hasNode ffmpeg=$hasFfmpeg blender=$hasBlender godot=$hasGodot python=$hasPy rust=$hasRust uv=$hasUv auto_editor=$hasAutoEditor whisper=$hasWhisper discrete_gpu=$hasDiscreteGpu ram_gb=$ramGb disk_free_gb=$diskFreeGb"
Write-Host "Recommended defaults:"
Write-Host "- Motion graphic (from scratch): Remotion (if node) / Motion Canvas / HyperFrames-style HTML / Manim (if python)"
Write-Host "- Footage edit (existing video): FFmpeg (default) / Editly (Node) / MoviePy (Python)"
Write-Host "- 3D video (simple/light): Three.js template (720p/30fps on low/mid iGPU)"
Write-Host "- 3D video (more features, web): Babylon.js or PlayCanvas"
Write-Host "- 3D video (cinematic): Blender headless Eevee on mid; Cycles/Unreal only on high"
Write-Host "- 2D game: Phaser (node) or Godot 2D"
Write-Host "- 3D game (low-mid): Godot 4 / Three.js / Babylon.js / PlayCanvas"
Write-Host "- 3D asset (procedural, CPU-only): GeoMeshy (Rust) / Sculta / OpenSCAD / CadQuery"
Write-Host "Missing prerequisites (install if needed):"
if (-not $hasNode) { Write-Host "  - node/npm (for Remotion/Three/Babylon/PlayCanvas/Phaser/R3F/Motion Canvas)" }
if (-not $hasFfmpeg) { Write-Host "  - ffmpeg (for mp4 encoding/audio mux)" }
if (-not $hasPy) { Write-Host "  - python3 (for Manim/Blender scripts/CAD)" }
if (-not $hasBlender) { Write-Host "  - blender (optional; for cinematic/full 3D animation pipeline)" }
if (-not $hasGodot) { Write-Host "  - godot4 (optional; for 2D/3D game engine workflow)" }
if (-not $hasRust) { Write-Host "  - rust/cargo (optional; for GeoMeshy/Sculta/Bevy)" }
if (-not $hasUv) { Write-Host "  - uv/uvx (optional; for Python MCP tools like Kinocut)" }
if (-not $hasAutoEditor) { Write-Host "  - auto-editor (optional; auto-cut silence/dead air)" }
if (-not $hasWhisper) { Write-Host "  - whisper (optional; speech-to-subtitles/captions workflow)" }
