#!/usr/bin/env bash
# Lightweight smoke check for this bundle (no network, no dependency installs).
# Usage: bash ./scripts/smoke_check.sh
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

fail() { echo "[FAIL] $*" >&2; exit 1; }
ok() { echo "[OK] $*"; }

need_file() { [ -f "$1" ] || fail "missing file: $1"; ok "file: $1"; }
need_exec() { [ -x "$1" ] || fail "not executable: $1"; ok "exec: $1"; }

echo "== Bundle smoke check =="

# Core docs/scripts
for f in README.md SKILL.md TOOLS.md scripts/detect_specs.sh scripts/detect_specs.ps1 scripts/new-project.sh; do
  need_file "$f"
done
for f in scripts/detect_specs.sh scripts/new-project.sh scripts/ffmpeg/frames_to_mp4.sh scripts/ffmpeg/resize_preset.sh scripts/ffmpeg/add_audio.sh scripts/ffmpeg/slideshow.sh; do
  need_exec "$f"
done

# Syntax checks
bash -n scripts/detect_specs.sh
bash -n scripts/new-project.sh
for f in scripts/ffmpeg/*.sh templates/3d-video-blender/render.sh templates/motion-p5js/render.sh templates/footage-ffmpeg/edit.sh templates/video-auto-editor/run.sh templates/video-captions/transcribe_whisper.sh templates/video-captions/burn_subtitles.sh; do bash -n "$f"; done
ok "bash syntax"

python3 -m py_compile templates/3d-video-blender/scene.py templates/motion-manim/main.py templates/video-moviepy/main.py
ok "python syntax"

# Template sanity
while IFS= read -r d; do
  [ -d "$d" ] || continue
  need_file "$d/README.md"
  base="$(basename "$d")"
  case "$base" in
    *-vite|motion-remotion|motion-motion-canvas|3d-r3f-remotion|2d-game-phaser|3d-game-threejs|3d-game-babylon|3d-babylon-vite|3d-playcanvas-vite|video-editly)
      need_file "$d/package.json" ;;
  esac
  case "$base" in
    3d-threejs-vite|3d-babylon-vite|3d-playcanvas-vite)
      need_file "$d/render.mjs" ;;
  esac
  case "$base" in
    2d-game-godot|3d-game-godot)
      need_file "$d/project.godot" ;;
  esac
  case "$base" in
    motion-manim|video-moviepy|video-auto-editor|video-captions)
      need_file "$d/requirements.txt" ;;
  esac
  case "$base" in
    3d-video-blender)
      need_file "$d/scene.py"; need_file "$d/render.sh" ;;
  esac
  case "$base" in
    footage-ffmpeg)
      need_file "$d/edit.sh" ;;
  esac
  case "$base" in
    video-auto-editor)
      need_file "$d/run.sh" ;;
  esac
  case "$base" in
    video-captions)
      need_file "$d/transcribe_whisper.sh"; need_file "$d/burn_subtitles.sh" ;;
  esac
  case "$base" in
    video-editly)
      need_file "$d/edit.spec.json" ;;
  esac
  case "$base" in
    motion-hyperframes|motion-p5js)
      need_file "$d/index.html" ;;
  esac
done < <(find templates -mindepth 1 -maxdepth 1 -type d | sort)

# Basic script behavior
tmpdir="$(mktemp -d)"
trap 'rm -rf "$tmpdir"' EXIT
bash ./scripts/new-project.sh motion-p5js "$tmpdir/my-p5" --goal "test" --notes "smoke" >/dev/null
[ -f "$tmpdir/my-p5/README.md" ] || fail "new-project.sh did not copy template"
[ -d "$tmpdir/my-p5/assets" ] || fail "new-project.sh did not create assets/"
[ -d "$tmpdir/my-p5/out" ] || fail "new-project.sh did not create out/"
[ -d "$tmpdir/my-p5/frames" ] || fail "new-project.sh did not create frames/"
[ -f "$tmpdir/my-p5/project.media.json" ] || fail "new-project.sh did not write project.media.json"
[ -f ".code-media-bundle/preferences.json" ] || fail "new-project.sh did not save bundle preference"
ok "new-project.sh copies template + creates folders + saves preference"

echo "All smoke checks passed."
