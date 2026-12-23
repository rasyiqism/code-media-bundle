#!/usr/bin/env bash
# Detect basic PC specs and installed tools to help choose a stack.
set -euo pipefail

has_cmd() { command -v "$1" >/dev/null 2>&1; }

echo "== OS =="
uname -a 2>/dev/null || true
if has_cmd sw_vers; then sw_vers; fi
if [ -f /etc/os-release ]; then cat /etc/os-release; fi

echo
echo "== CPU =="
if has_cmd lscpu; then lscpu | grep -E 'Model name|CPU\(s\)|Thread|Core|Architecture' || true; fi
if has_cmd sysctl; then
  sysctl -n machdep.cpu.brand_string 2>/dev/null || true
  sysctl -n hw.ncpu 2>/dev/null || true
fi

echo
echo "== RAM =="
RAM_GB=""
if has_cmd free; then
  free -h
  RAM_GB=$(free -g | awk '/^Mem:/{print $2}' || true)
fi
if has_cmd sysctl; then
  mem_bytes=$(sysctl -n hw.memsize 2>/dev/null || true)
  if [ -n "${mem_bytes}" ]; then
    awk -v b="$mem_bytes" 'BEGIN{printf "%.1f GB\n", b/1024/1024/1024}'
    RAM_GB=$(awk -v b="$mem_bytes" 'BEGIN{printf "%d", b/1024/1024/1024}')
  fi
fi
if [ -z "${RAM_GB}" ] && [ -r /proc/meminfo ]; then
  RAM_GB=$(awk '/MemTotal:/{printf "%d", $2/1024/1024}' /proc/meminfo)
  echo "${RAM_GB} GB (from /proc/meminfo)"
fi

echo
echo "== GPU =="
GPU_INFO=""
if has_cmd nvidia-smi; then
  GPU_INFO=$(nvidia-smi --query-gpu=name,memory.total --format=csv,noheader 2>/dev/null || true)
  if [ -n "$GPU_INFO" ]; then echo "$GPU_INFO"; fi
fi
if has_cmd lspci; then
  lspci_gpu=$(lspci 2>/dev/null | grep -Ei 'vga|3d|display' || true)
  if [ -n "$lspci_gpu" ]; then echo "$lspci_gpu"; fi
fi
if has_cmd system_profiler; then
  system_profiler SPDisplaysDataType 2>/dev/null | grep -E 'Chipset Model|VRAM|Metal|Vendor' || true
fi
if [ -z "${GPU_INFO}" ] && [ -z "${lspci_gpu:-}" ] && ! has_cmd system_profiler; then
  echo "(no GPU probe tool found)"
fi

echo
echo "== Disk free (cwd) =="
DISK_FREE_GB=""
if has_cmd df; then
  df -h . 2>/dev/null | tail -1 || true
  # Linux df -Pk gives KB blocks
  DISK_FREE_GB=$(df -Pk . 2>/dev/null | awk 'NR==2{printf "%d", $4/1024/1024}' || true)
fi

echo
echo "== Installed tools =="
for cmd in node npm pnpm yarn python3 python ffmpeg ffprobe blender godot godot4 unrealEditor java rustc cargo go uv uvx npx auto-editor whisper; do
  if has_cmd "$cmd"; then
    printf "%-10s %s\n" "$cmd" "$(command -v "$cmd")"
  fi
done

echo
echo "== Versions (key tools) =="
node --version 2>/dev/null || true
npm --version 2>/dev/null || true
python3 --version 2>/dev/null || python --version 2>/dev/null || true
ffmpeg -version 2>/dev/null | head -1 || true
blender --version 2>/dev/null | head -1 || true
godot4 --version 2>/dev/null || godot --version 2>/dev/null || true
rustc --version 2>/dev/null || true
cargo --version 2>/dev/null || true

echo
echo "== Auto recommendation =="
HAS_NODE=$(has_cmd node && echo yes || echo no)
HAS_FFMPEG=$(has_cmd ffmpeg && echo yes || echo no)
HAS_BLENDER=$(has_cmd blender && echo yes || echo no)
HAS_GODOT=$( (has_cmd godot4 || has_cmd godot) && echo yes || echo no)
HAS_PY=$( (has_cmd python3 || has_cmd python) && echo yes || echo no)
HAS_RUST=$( (has_cmd cargo || has_cmd rustc) && echo yes || echo no)
HAS_UV=$( (has_cmd uvx || has_cmd uv) && echo yes || echo no)
HAS_AUTO_EDITOR=$(has_cmd auto-editor && echo yes || echo no)
HAS_WHISPER=$(has_cmd whisper && echo yes || echo no)
HAS_NVIDIA=$(has_cmd nvidia-smi && nvidia-smi >/dev/null 2>&1 && echo yes || echo no)
HAS_DISCRETE_GPU="no"
if [ "$HAS_NVIDIA" = "yes" ]; then
  HAS_DISCRETE_GPU="yes"
elif has_cmd lspci; then
  if lspci 2>/dev/null | grep -Ei 'vga|3d|display' | grep -Eqi 'nvidia|amd|radeon|rx |rtx |gtx '; then
    HAS_DISCRETE_GPU="yes"
  fi
fi

TIER="mid"
if [ -n "${RAM_GB}" ] && [ "${RAM_GB}" -le 8 ] && [ "$HAS_DISCRETE_GPU" = "no" ]; then
  TIER="low"
elif [ -n "${RAM_GB}" ] && [ "${RAM_GB}" -ge 32 ] && [ "$HAS_DISCRETE_GPU" = "yes" ]; then
  TIER="high"
fi

echo "tier: $TIER (heuristic)"
echo "node=$HAS_NODE ffmpeg=$HAS_FFMPEG blender=$HAS_BLENDER godot=$HAS_GODOT python=$HAS_PY rust=$HAS_RUST uv=$HAS_UV auto_editor=$HAS_AUTO_EDITOR whisper=$HAS_WHISPER discrete_gpu=$HAS_DISCRETE_GPU ram_gb=${RAM_GB:-unknown} disk_free_gb=${DISK_FREE_GB:-unknown}"

echo "Recommended defaults:"
echo "- Motion graphic (from scratch): Remotion (if node) / Motion Canvas / HyperFrames-style HTML / Manim (if python)"
echo "- Footage edit (existing video): FFmpeg (default) / Editly (Node) / MoviePy (Python)"
echo "- 3D video (simple/light): Three.js template (720p/30fps on low/mid iGPU)"
echo "- 3D video (more features, web): Babylon.js or PlayCanvas"
echo "- 3D video (cinematic): Blender headless Eevee on mid; Cycles/Unreal only on high"
echo "- 2D game: Phaser (node) or Godot 2D"
echo "- 3D game (low-mid): Godot 4 / Three.js / Babylon.js / PlayCanvas"
echo "- 3D asset (procedural, CPU-only): GeoMeshy (Rust) / Sculta / OpenSCAD / CadQuery"

echo "Missing prerequisites (install if needed):"
[ "$HAS_NODE" = "no" ] && echo "  - node/npm (for Remotion/Three/Babylon/PlayCanvas/Phaser/R3F/Motion Canvas)"
[ "$HAS_FFMPEG" = "no" ] && echo "  - ffmpeg (for mp4 encoding/audio mux)"
[ "$HAS_PY" = "no" ] && echo "  - python3 (for Manim/Blender scripts/CAD)"
[ "$HAS_BLENDER" = "no" ] && echo "  - blender (optional; for cinematic/full 3D animation pipeline)"
[ "$HAS_GODOT" = "no" ] && echo "  - godot4 (optional; for 2D/3D game engine workflow)"
[ "$HAS_RUST" = "no" ] && echo "  - rust/cargo (optional; for GeoMeshy/Sculta/Bevy)"
[ "$HAS_UV" = "no" ] && echo "  - uv/uvx (optional; for Python MCP tools like Kinocut)"
[ "$HAS_AUTO_EDITOR" = "no" ] && echo "  - auto-editor (optional; auto-cut silence/dead air)"
[ "$HAS_WHISPER" = "no" ] && echo "  - whisper (optional; speech-to-subtitles/captions workflow)"
true
