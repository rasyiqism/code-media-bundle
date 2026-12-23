#!/usr/bin/env bash
# Mux/replace audio into a video.
# Usage: ./add_audio.sh input.mp4 audio.mp3 out.mp4
set -euo pipefail
IN_V="${1:?input video required}"
IN_A="${2:?input audio required}"
OUT="${3:?output required}"
ffmpeg -y -i "$IN_V" -i "$IN_A" -c:v copy -c:a aac -shortest "$OUT"
echo "Wrote $OUT"
