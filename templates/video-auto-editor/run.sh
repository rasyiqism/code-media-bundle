#!/usr/bin/env bash
set -euo pipefail

# Auto-edit (silence/dead-air removal) starter.
# Usage:
#   ./run.sh input.mp4
#   ./run.sh input.mp4 --export premiere

if [ $# -lt 1 ]; then
  echo "Usage: $0 <input-video> [extra auto-editor args...]" >&2
  exit 1
fi

IN="$1"
shift || true

if [ ! -f "$IN" ]; then
  echo "Input not found: $IN" >&2
  exit 1
fi

mkdir -p out
base="$(basename "$IN")"
stem="${base%.*}"

# Default: render an edited mp4. Extra args are passed through.
auto-editor "$IN" --output "out/${stem}_auto.mp4" "$@"

echo "Wrote output to out/${stem}_auto.mp4 (or the export format you selected)"
