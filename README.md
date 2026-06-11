# CodeMao Pet

CodeMao Pet is a shareable Codex skill that installs and wakes the CodeMao desktop pet.

## What It Includes

- `SKILL.md`: Codex skill instructions.
- `assets/pet/pet.json`: Custom pet metadata.
- `assets/pet/spritesheet-compact.webp`: CodeMao pet spritesheet.
- `scripts/install-codemao.sh`: Copies the pet into Codex's custom pet directory.
- `scripts/activate-codemao.sh`: Selects `custom:CodeMao` and opens the Codex pet overlay.
- `install.sh`: Installs this skill, installs the pet, and wakes it.

## One Command Install

Run this in Terminal:

```bash
tmp="$(mktemp -d)" && curl -L "https://github.com/chanchuancc/codemao-pet/archive/refs/heads/main.zip" -o "$tmp/codemao-pet.zip" && unzip -q "$tmp/codemao-pet.zip" -d "$tmp" && bash "$tmp"/codemao-pet-main/install.sh
```

Codex users can also ask Codex:

```text
Install the codemao-pet skill from https://github.com/chanchuancc/codemao-pet using path . and name codemao-pet, then use $codemao-pet to install and wake CodeMao.
```

## Local Install

From this directory:

```bash
bash install.sh
```

The installer copies the skill to:

```text
${CODEX_HOME:-$HOME/.codex}/skills/codemao-pet
```

Then it installs the pet files to:

```text
${CODEX_HOME:-$HOME/.codex}/pets/CodeMao
```

Finally, it selects:

```text
custom:CodeMao
```

Restart Codex once if the old pet is still cached.

## Validate

```bash
test -f "${CODEX_HOME:-$HOME/.codex}/pets/CodeMao/pet.json"
test -f "${CODEX_HOME:-$HOME/.codex}/pets/CodeMao/spritesheet-compact.webp"
grep -q '"spritesheetPath": "spritesheet-compact.webp"' "${CODEX_HOME:-$HOME/.codex}/pets/CodeMao/pet.json"
```
