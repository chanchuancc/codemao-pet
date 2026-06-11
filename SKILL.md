---
name: codemao-pet
description: Install, activate, validate, or package the CodeMao custom Codex desktop pet. Use when the user asks for CodeMao, 编程猫, a Codex pet/avatar, Wake Pet, installing a shared pet skill, activating the CodeMao desktop mascot, or checking the bundled CodeMao pet assets.
---

# CodeMao Pet

## Overview

Use this skill to install and wake the bundled CodeMao desktop pet in Codex. The skill ships the pet metadata and spritesheet under `assets/pet/`, plus deterministic QA artifacts under `assets/qa/`.

CodeMao is already packaged as a Codex-compatible custom pet:

- Pet id: `CodeMao`
- Codex selection id: `custom:CodeMao`
- Install target: `${CODEX_HOME:-$HOME/.codex}/pets/CodeMao`
- Spritesheet: `spritesheet-compact.webp`

## Quick Workflow

1. Install CodeMao by running `scripts/install-codemao.sh`.
2. Activate and wake CodeMao by running `scripts/activate-codemao.sh`.
3. If Codex still shows a cached older pet, ask the user to close and wake the pet again, or restart Codex once.

Use the scripts instead of rewriting file-copy or state-editing logic.

## Manual Steps

If scripts cannot run, copy these files:

```bash
mkdir -p "${CODEX_HOME:-$HOME/.codex}/pets/CodeMao"
cp assets/pet/pet.json "${CODEX_HOME:-$HOME/.codex}/pets/CodeMao/pet.json"
cp assets/pet/spritesheet-compact.webp "${CODEX_HOME:-$HOME/.codex}/pets/CodeMao/spritesheet-compact.webp"
```

Then set the selected avatar id to `custom:CodeMao` in `${CODEX_HOME:-$HOME/.codex}/.codex-global-state.json` and open:

```bash
open codex://avatar-overlay
```

## Validation

Before reporting success, check that:

- `${CODEX_HOME:-$HOME/.codex}/pets/CodeMao/pet.json` exists.
- `${CODEX_HOME:-$HOME/.codex}/pets/CodeMao/spritesheet-compact.webp` exists.
- `pet.json` contains `"spritesheetPath": "spritesheet-compact.webp"`.
- Codex state uses `selected-avatar-id` equal to `custom:CodeMao`.

The bundled compact atlas is `1536x936`, WebP/RGBA, and has no transparent RGB residue. It intentionally uses shorter frame cells to reduce the desktop pet click rectangle around CodeMao.

## Sharing

Custom pets are local files. They do not automatically follow a Codex account to another computer. To share CodeMao, share this skill folder, a zip of it, or a GitHub repo path.

If the recipient has the zip locally, they can run:

```bash
bash install.sh
```

If the zip is hosted at a public URL, they can run the one-command installer from `README.md`.

If the skill is hosted in a GitHub repo, they can ask Codex:

```text
Install the codemao-pet skill from https://github.com/chanchuancc/codemao-pet using path . and name codemao-pet, then use $codemao-pet to install and wake CodeMao.
```
