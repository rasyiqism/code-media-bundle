#!/usr/bin/env bash
set -euo pipefail
OUT="${1:-./frames}"
FPS="${2:-24}"
FRAMES="${3:-120}"

mkdir -p "$OUT"
blender -b -P scene.py -- --out "$OUT" --fps "$FPS" --frames "$FRAMES"
ffmpeg -y -framerate "$FPS" -i "$OUT/frame_%04d.png" -pix_fmt yuv420p out.mp4
echo "Wrote out.mp4"
