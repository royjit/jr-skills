#!/usr/bin/env bash
# Links every skill in this repo into ~/.claude/skills so Claude Code loads it in all projects.
set -euo pipefail
repo="$(cd "$(dirname "$0")" && pwd)"
mkdir -p "$HOME/.claude/skills"
for skill in "$repo"/skills/*/; do
  name="$(basename "$skill")"
  target="$HOME/.claude/skills/$name"
  if [ -e "$target" ] && [ ! -L "$target" ]; then
    echo "skip $name: $target exists and is not a symlink"
    continue
  fi
  ln -sfn "${skill%/}" "$target"
  echo "linked $name -> $target"
done
