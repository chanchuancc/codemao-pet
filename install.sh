#!/usr/bin/env bash
set -euo pipefail

SOURCE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CODEX_HOME_DIR="${CODEX_HOME:-$HOME/.codex}"
SKILLS_DIR="$CODEX_HOME_DIR/skills"
TARGET_DIR="$SKILLS_DIR/codemao-pet"

mkdir -p "$SKILLS_DIR"

if [[ "$SOURCE_DIR" != "$TARGET_DIR" ]]; then
  TMP_TARGET="$TARGET_DIR.tmp.$$"
  rm -rf "$TMP_TARGET"
  mkdir -p "$TMP_TARGET"

  tar \
    --exclude='.git' \
    --exclude='*.zip' \
    -C "$SOURCE_DIR" \
    -cf - . | tar -C "$TMP_TARGET" -xf -

  rm -rf "$TARGET_DIR"
  mv "$TMP_TARGET" "$TARGET_DIR"
fi

chmod +x "$TARGET_DIR/install.sh" "$TARGET_DIR/scripts/install-codemao.sh" "$TARGET_DIR/scripts/activate-codemao.sh"

"$TARGET_DIR/scripts/install-codemao.sh"
"$TARGET_DIR/scripts/activate-codemao.sh"

echo "CodeMao skill installed at $TARGET_DIR"
echo "Restart Codex once to pick up the skill if it was already running."
