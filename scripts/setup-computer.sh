#!/usr/bin/env bash
# KE4CON Engineering Standard - set up (or refresh) THIS computer.  macOS / Linux.
# Safe to run again at any time. Run it once on every computer you work on:
#   curl -fsSL https://raw.githubusercontent.com/KE4CON/Engineering-Standards/main/scripts/setup-computer.sh | bash
#
# 1. Downloads the standard to ~/.claude/ke4con-standard (or updates it).
# 2. If ~/.claude/CLAUDE.md does not import the standard, backs it up and writes templates/user-CLAUDE.md.
# 3. Adds a Claude Code start-up hook (in ~/.claude/settings.json) that updates the standard at the start
#    of every session. Settings are backed up first; nothing else in them is changed.
# 4. Moves any old "document-standard" skill that still uses the retired Look A out of the skills folder.
# Windows has the same script in PowerShell: scripts/setup-computer.ps1.
set -eu

REPO_URL="https://github.com/KE4CON/Engineering-Standards.git"
CLAUDE_DIR="$HOME/.claude"
STD="$CLAUDE_DIR/ke4con-standard"
STAMP="$(date +%Y-%m-%d-%H%M%S)"
mkdir -p "$CLAUDE_DIR"

command -v git >/dev/null 2>&1 || { echo "Git is not installed. On a Mac, run: xcode-select --install   then run this again."; exit 1; }

# 1 - the standard
if [ -d "$STD/.git" ]; then
  git -C "$STD" pull --ff-only -q
  echo "Updated the standard in $STD"
else
  git clone -q "$REPO_URL" "$STD"
  echo "Downloaded the standard to $STD"
fi

# 2 - the user-level CLAUDE.md
G="$CLAUDE_DIR/CLAUDE.md"
if [ -f "$G" ] && grep -q "ke4con-standard/ESSENTIALS.md" "$G"; then
  echo "Your CLAUDE.md already imports the standard - left as it is."
else
  if [ -f "$G" ]; then
    cp "$G" "$G.backup-$STAMP"
    echo "Saved your old CLAUDE.md as CLAUDE.md.backup-$STAMP - copy anything private from it into the new"
    echo "file's \"Private - this computer only\" section."
  fi
  cp "$STD/templates/user-CLAUDE.md" "$G"
  echo "Wrote a new CLAUDE.md that imports the standard."
fi

# 3 - the start-up hook
S="$CLAUDE_DIR/settings.json"
if [ -f "$S" ] && grep -q "ke4con-standard" "$S"; then
  echo "The start-up hook is already in settings.json."
elif command -v python3 >/dev/null 2>&1; then
  [ -f "$S" ] && cp "$S" "$S.backup-$STAMP"
  python3 - "$S" <<'PY'
import json, os, sys
path = sys.argv[1]
data = {}
if os.path.exists(path) and os.path.getsize(path) > 0:
    with open(path, encoding="utf-8") as f:
        data = json.load(f)
hook = {"type": "command", "shell": "bash", "timeout": 30,
        "command": 'git -C "$HOME/.claude/ke4con-standard" pull --ff-only -q >/dev/null 2>&1 || true'}
data.setdefault("hooks", {}).setdefault("SessionStart", []).append({"hooks": [hook]})
with open(path, "w", encoding="utf-8") as f:
    json.dump(data, f, indent=2)
    f.write("\n")
PY
  echo "Added the start-up hook to settings.json (old settings saved as settings.json.backup-$STAMP)."
else
  echo "python3 was not found, so the start-up hook was NOT added. Ask Claude to add it, or update the"
  echo "standard by hand now and then:  git -C ~/.claude/ke4con-standard pull"
fi

# 4 - retire a Look A document-standard skill
SK="$CLAUDE_DIR/skills/document-standard"
if [ -f "$SK/SKILL.md" ] && grep -q "0F2A4A" "$SK/SKILL.md"; then
  mkdir -p "$CLAUDE_DIR/retired-skills"
  mv "$SK" "$CLAUDE_DIR/retired-skills/document-standard-lookA-$STAMP"
  echo "Moved the old document-standard skill (retired Look A) to ~/.claude/retired-skills/ - not deleted."
fi

echo
echo "OK - this computer follows KE4CON Engineering Standard $(cat "$STD/VERSION")."
