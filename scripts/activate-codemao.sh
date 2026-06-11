#!/usr/bin/env bash
set -euo pipefail

CODEX_HOME_DIR="${CODEX_HOME:-$HOME/.codex}"
STATE_FILE="$CODEX_HOME_DIR/.codex-global-state.json"
NODE_BIN="${NODE_BIN:-}"

if [[ -z "$NODE_BIN" ]]; then
  if [[ -x "/Applications/Codex.app/Contents/Resources/node" ]]; then
    NODE_BIN="/Applications/Codex.app/Contents/Resources/node"
  else
    NODE_BIN="node"
  fi
fi

mkdir -p "$CODEX_HOME_DIR"
"$NODE_BIN" -e '
const fs = require("fs");
const home = process.env.CODEX_HOME || `${process.env.HOME}/.codex`;
const p = `${home}/.codex-global-state.json`;
const data = fs.existsSync(p) ? JSON.parse(fs.readFileSync(p, "utf8")) : {};
data["electron-persisted-atom-state"] ||= {};
data["electron-persisted-atom-state"]["selected-avatar-id"] = "custom:CodeMao";
data["electron-avatar-overlay-open"] = true;
fs.writeFileSync(p, JSON.stringify(data));
console.log("Selected custom:CodeMao");
'

open codex://avatar-overlay >/dev/null 2>&1 || true
echo "Wake Pet requested. Restart Codex once if an older cached pet remains visible."
