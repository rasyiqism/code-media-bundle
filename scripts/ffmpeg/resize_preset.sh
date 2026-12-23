#!/usr/bin/env bash
# Resize video to common presets.
# Usage: ./resize_preset.sh in.mp4 out.mp4 <preset>
# Presets: 1080p-landscape 720p-landscape 1080p-portrait 720p-portrait 1080p-square
set -euo pipefail
IN="${1:?input required}"
OUT="${2:?output required}"
PRESET="${3:-720p-landscape}"
case "$PRESET" in
  1080p-landscape)  SCALE="1920:1080" ;;
  720p-landscape)   SCALE="1280:720" ;;
  1080p-portrait)   SCALE="1080:1920" ;;
  720p-portrait)    SCALE="720:1280" ;;
  1080p-square)     SCALE="1080:1080" ;;
  720p-square)      SCALE="720:720" ;;
  *) echo "Unknown preset: $PRESET" >&2; exit 1 ;;
esac
ffmpeg -y -i "$IN" -vf "scale=${SCALE}:force_original_aspect_ratio=decrease,pad=${SCALE}:(ow-iw)/2:(oh-ih)/2" -c:v libx264 -pix_fmt yuv420p -crf 18 -preset medium -c:a aac "$OUT"
echo "Wrote $OUT ($PRESET)"
