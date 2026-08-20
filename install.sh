#!/usr/bin/env bash
# Symlinks every skill in this repo into ~/.claude/skills (or $CLAUDE_SKILLS_DIR).
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_DIR="${CLAUDE_SKILLS_DIR:-$HOME/.claude/skills}"

mkdir -p "$SKILLS_DIR"

find "$REPO_DIR" -name SKILL.md -not -path "*/.git/*" | while read -r skill_md; do
  skill_dir="$(dirname "$skill_md")"
  skill_name="$(basename "$skill_dir")"
  target="$SKILLS_DIR/$skill_name"

  if [ -L "$target" ] && [ "$(readlink "$target")" = "$skill_dir" ]; then
    echo "= $skill_name already linked"
    continue
  fi

  if [ -e "$target" ]; then
    echo "! $target exists and is not a symlink to this repo, skipping"
    continue
  fi

  ln -s "$skill_dir" "$target"
  echo "+ linked $skill_name -> $skill_dir"
done
