#!/usr/bin/env bash
# Symlink configs from this repo into place. Existing entries are skipped.
set -euo pipefail

repo="$(cd "$(dirname "$0")" && pwd)"

link() {
  local src="$repo/$1"
  local target="$2"

  if [ -e "$target" ] || [ -L "$target" ]; then
    echo "skip  $target"
    return
  fi

  mkdir -p "$(dirname "$target")"
  ln -s "$src" "$target"
  echo "link  $target"
}

link nvim                "$HOME/.config/nvim"
link rex                 "$HOME/.config/rex"
link git/.gitconfig      "$HOME/.gitconfig"
link tmux/.tmux.conf     "$HOME/.tmux.conf"
link claude/CLAUDE.md    "$HOME/.claude/CLAUDE.md"
link claude/settings.json "$HOME/.claude/settings.json"
link claude/statusline.sh "$HOME/.claude/statusline.sh"

"$repo/claude/link-skills.sh"
