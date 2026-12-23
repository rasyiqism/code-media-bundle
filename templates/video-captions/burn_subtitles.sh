#!/usr/bin/env bash
set -euo pipefail

# Burn SRT subtitles into a video.
# Usage: ./burn_subtitles.sh input.mp4 subs.srt out.mp4

if [ $# -lt 3 ]; then
  echo "Usage: $0 <input-video> <subs.srt> <output-video>" >&2
  exit 1
fi

IN="$1"
SUBS="$2"
OUT="$3"

if [ ! -f "$IN" ]; then echo "Input not found: $IN" >&2; exit 1; fi
if [ ! -f "$SUBS" ]; then echo "Subtitle file not found: $SUBS" >&2; exit 1; fi

mkdir -p "$(dirname "$OUT")"

# Basic readable subtitle style; tweak force_style as needed.
ffmpeg -y -i "$IN" -vf "subtitles=${SUBS}:force_style='FontSize=22,Outline=2,Shadow=1'" \
  -c:v libx264 -crf 18 -preset medium -c:a aac "$OUT"

echo "Wrote $OUT"
