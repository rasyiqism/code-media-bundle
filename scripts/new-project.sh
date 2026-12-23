#!/usr/bin/env bash
# Create a new project by copying a template from this bundle.
# Also saves selected preference and creates common project folders.
#
# Usage:
#   ./scripts/new-project.sh <template-name> [new-project-dir] [--goal "text"] [--notes "text"]
#   (if new-project-dir omitted, defaults to ./projects/my-<template>-project)
#
# Examples:
#   ./scripts/new-project.sh motion-remotion ./my-video
#   ./scripts/new-project.sh footage-ffmpeg ./edit-job --goal "potong video podcast"
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TEMPLATES="$ROOT/templates"
PREF_DIR="$ROOT/.code-media-bundle"
PREF_FILE="$PREF_DIR/preferences.json"

usage() {
  echo "Usage: $0 <template-name> [new-project-dir] [--goal \"text\"] [--notes \"text\"]" >&2
  echo "Default project dir: <current-working-dir>/projects/my-<template>-project" >&2
  echo "Override base dir with CODE_MEDIA_PROJECTS_DIR=/path/to/projects" >&2
  echo "Available templates:" >&2
  ls -1 "$TEMPLATES" >&2
  exit 1
}

[ $# -ge 1 ] || usage

NAME="$1"
shift 1

DEST=""
if [ $# -gt 0 ] && [[ "${1:-}" != --* ]]; then
  DEST="$1"
  shift 1
fi

if [ -z "$DEST" ]; then
  BASE_DIR="${CODE_MEDIA_PROJECTS_DIR:-$PWD/projects}"
  mkdir -p "$BASE_DIR"
  DEST="$BASE_DIR/my-${NAME}-project"
  i=2
  while [ -e "$DEST" ]; do
    DEST="$BASE_DIR/my-${NAME}-project-$i"
    i=$((i+1))
  done
fi

GOAL=""
NOTES=""
while [ $# -gt 0 ]; do
  case "$1" in
    --goal)
      GOAL="${2:-}"
      shift 2
      ;;
    --notes)
      NOTES="${2:-}"
      shift 2
      ;;
    -h|--help)
      usage
      ;;
    *)
      echo "Unknown argument: $1" >&2
      usage
      ;;
  esac
done

SRC="$TEMPLATES/$NAME"

if [ ! -d "$SRC" ]; then
  echo "Template not found: $NAME" >&2
  usage
fi
if [ -e "$DEST" ]; then
  echo "Destination already exists: $DEST" >&2
  exit 1
fi

mkdir -p "$(dirname "$DEST")"
cp -r "$SRC" "$DEST"

# Create common project folders (non-destructive)
mkdir -p "$DEST/assets" "$DEST/out"
case "$NAME" in
  3d-*|motion-p5js|motion-hyperframes)
    mkdir -p "$DEST/frames"
    ;;
esac
case "$NAME" in
  footage-ffmpeg|video-editly|video-moviepy|video-auto-editor|video-captions)
    mkdir -p "$DEST/input" "$DEST/out"
    ;;
esac

# Save project metadata (preference/choice) inside the new project
python3 - "$DEST" "$NAME" "$GOAL" "$NOTES" "$ROOT" <<'PY'
import json, os, sys, datetime
dest, template, goal, notes, root = sys.argv[1:6]
meta = {
    "template": template,
    "goal": goal,
    "notes": notes,
    "createdAt": datetime.datetime.now().astimezone().isoformat(),
    "bundleRoot": root,
}
path = os.path.join(dest, "project.media.json")
with open(path, "w", encoding="utf-8") as f:
    json.dump(meta, f, indent=2, ensure_ascii=False)
    f.write("\n")
print(path)
PY

# Save last preference in bundle (local, ignored by git)
mkdir -p "$PREF_DIR"
python3 - "$PREF_FILE" "$NAME" "$DEST" "$GOAL" "$NOTES" <<'PY'
import json, os, sys, datetime
pref_file, template, dest, goal, notes = sys.argv[1:6]
data = {"history": []}
if os.path.exists(pref_file):
    try:
        with open(pref_file, "r", encoding="utf-8") as f:
            data = json.load(f)
    except Exception:
        data = {"history": []}
entry = {
    "template": template,
    "projectPath": os.path.abspath(dest),
    "goal": goal,
    "notes": notes,
    "savedAt": datetime.datetime.now().astimezone().isoformat(),
}
data["lastChoice"] = entry
hist = data.get("history", [])
hist.append(entry)
data["history"] = hist[-20:]
with open(pref_file, "w", encoding="utf-8") as f:
    json.dump(data, f, indent=2, ensure_ascii=False)
    f.write("\n")
print(pref_file)
PY

echo "Created $DEST from template '$NAME'"
echo "Saved project preference: $DEST/project.media.json"
echo "Saved bundle preference: $PREF_FILE"
echo "Created folders: assets/ out/$( [ -d "$DEST/frames" ] && printf ' frames/'; [ -d "$DEST/input" ] && printf ' input/')" 
echo "Next:"
echo "  cd $DEST"
echo "  # then follow README.md"
