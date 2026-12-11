#!/usr/bin/env bash
# Install /deepdive into Claude Code by symlinking the skill into ~/.claude/skills.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
mkdir -p "$HOME/.claude/skills"
ln -sfn "$here/deepdive" "$HOME/.claude/skills/deepdive"
chmod +x "$here/deepdive/scripts/campaign.py"
echo "Installed: ~/.claude/skills/deepdive -> $here/deepdive"
echo "Restart Claude Code (or start a new session), then type /deepdive"
