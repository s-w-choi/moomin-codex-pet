#!/usr/bin/env sh
set -eu

SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
PET_ID=moomin
SRC="$SCRIPT_DIR/codex/pets/$PET_ID"
CODEX_HOME_DIR="${CODEX_HOME:-$HOME/.codex}"
DEST="$CODEX_HOME_DIR/pets/$PET_ID"

if [ ! -f "$SRC/pet.json" ] || [ ! -f "$SRC/spritesheet.webp" ]; then
  echo "Missing pet package under $SRC" >&2
  exit 1
fi

mkdir -p "$DEST"
cp "$SRC/pet.json" "$DEST/pet.json"
cp "$SRC/spritesheet.webp" "$DEST/spritesheet.webp"

echo "Installed $PET_ID to $DEST"
