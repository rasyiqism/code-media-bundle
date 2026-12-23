#!/usr/bin/env bash
# Create a new project by copying a template from this bundle.
# Usage: ./scripts/new-project.sh <template-name> <new-project-dir>
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TEMPLATES="$ROOT/templates"

usage() {
  echo "Usage: $0 <template-name> <new-project-dir>" >&2
  echo "Available templates:" >&2
  ls -1 "$TEMPLATES" >&2
  exit 1
}

[ $# -ge 2 ] || usage
NAME="$1"
DEST="$2"
SRC="$TEMPLATES/$NAME"

if [ ! -d "$SRC" ]; then
  echo "Template not found: $NAME" >&2
  usage
fi
if [ -e "$DEST" ]; then
  echo "Destination already exists: $DEST" >&2
  exit 1
fi

cp -r "$SRC" "$DEST"
echo "Created $DEST from template '$NAME'"
echo "Next:"
echo "  cd $DEST"
echo "  # then follow README.md"
