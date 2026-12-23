#!/usr/bin/env bash
set -euo pipefail

# Generate SRT subtitles using Python Whisper.
# Usage: ./transcribe_whisper.sh input.mp4 out/input.srt [model]
# Models: tiny/base/small/medium/large (bigger = slower/better)

if [ $# -lt 2 ]; then
  echo "Usage: $0 <input-media> <output.srt> [model]" >&2
  exit 1
fi

IN="$1"
OUT="$2"
MODEL="${3:-small}"

if [ ! -f "$IN" ]; then
  echo "Input not found: $IN" >&2
  exit 1
fi

mkdir -p "$(dirname "$OUT")"
tmpdir="$(mktemp -d)"
trap 'rm -rf "$tmpdir"' EXIT

# Whisper writes <name>.srt in output_dir
whisper "$IN" --model "$MODEL" --output_format srt --output_dir "$tmpdir" >/dev/null

srt_file="$(find "$tmpdir" -maxdepth 1 -type f -name '*.srt' | head -n 1)"
if [ -z "$srt_file" ]; then
  echo "Whisper did not produce an SRT file" >&2
  exit 1
fi

cp "$srt_file" "$OUT"
echo "Wrote $OUT"
