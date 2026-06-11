#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILL_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
PET_SOURCE="$SKILL_DIR/assets/pet"
PET_TARGET="${CODEX_HOME:-$HOME/.codex}/pets/CodeMao"

mkdir -p "$PET_TARGET"
cp "$PET_SOURCE/pet.json" "$PET_TARGET/pet.json"
cp "$PET_SOURCE/spritesheet-compact.webp" "$PET_TARGET/spritesheet-compact.webp"

echo "Installed CodeMao to $PET_TARGET"
