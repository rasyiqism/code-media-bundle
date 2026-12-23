#!/usr/bin/env bash
# Encode image frames to mp4.
# Usage: ./frames_to_mp4.sh <frames_pattern> <out.mp4> [fps]
# Example: ./frames_to_mp4.sh 'frames/frame_%04d.png' out.mp4 30
set -euo pipefail
PATTERN="${1:?frames pattern required (e.g. frames/frame_%04d.png)}"
OUT="${2:?output mp4 required}"
FPS="${3:-30}"
ffmpeg -y -framerate "$FPS" -i "$PATTERN" -c:v libx264 -pix_fmt yuv420p -crf 18 -preset medium "$OUT"
echo "Wrote $OUT"
