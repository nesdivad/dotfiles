#!/usr/bin/env bash
# Symlink every skill in this repo into ~/.claude/skills. Existing entries are skipped.
set -euo pipefail

src="$(cd "$(dirname "$0")/skills" && pwd)"
dest="$HOME/.claude/skills"

mkdir -p "$dest"

for dir in "$src"/*/; do
  name="$(basename "$dir")"
  target="$dest/$name"

  if [ -e "$target" ] || [ -L "$target" ]; then
    echo "skip  $name"
    continue
  fi

  ln -s "$src/$name" "$target"
  echo "link  $name"
done
