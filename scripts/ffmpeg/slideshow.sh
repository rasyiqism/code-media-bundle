#!/usr/bin/env bash
# Make a simple slideshow video from images.
# Usage: ./slideshow.sh 'images/*.png' out.mp4 3 30
# Args: input_glob output seconds_per_image fps
set -euo pipefail
GLOB="${1:?image glob required}"
OUT="${2:?output required}"
SECS="${3:-3}"
FPS="${4:-30}"
# Note: for mixed sizes add scale/pad filters. This assumes same-size images.
ffmpeg -y -framerate "1/${SECS}" -pattern_type glob -i "$GLOB" -r "$FPS" -c:v libx264 -pix_fmt yuv420p -vf "scale=1280:720:force_original_aspect_ratio=decrease,pad=1280:720:(ow-iw)/2:(oh-ih)/2" "$OUT"
echo "Wrote $OUT"
