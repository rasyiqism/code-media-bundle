#!/usr/bin/env bash
set -euo pipefail

# Example footage edit pipeline.
# Usage: ./edit.sh input.mp4 [start] [end]
# Requires: ffmpeg

IN="${1:-input.mp4}"
START="${2:-00:00:00}"
END="${3:-00:00:10}"

mkdir -p out

# 1) Trim clip
ffmpeg -y -i "$IN" -ss "$START" -to "$END" -c:v libx264 -crf 18 -preset medium -c:a aac out/clip_trim.mp4

# 2) Export a vertical version (9:16)
ffmpeg -y -i out/clip_trim.mp4 \
  -vf "scale=1080:1920:force_original_aspect_ratio=decrease,pad=1080:1920:(ow-iw)/2:(oh-ih)/2" \
  -c:v libx264 -crf 18 -preset medium -c:a aac out/clip_vertical.mp4

echo "Wrote:"
echo "  out/clip_trim.mp4"
echo "  out/clip_vertical.mp4"
