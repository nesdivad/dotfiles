#!/usr/bin/env bash
# Claude Code status line: model | dir | git branch | context usage
# Reads session JSON on stdin. Requires jq.

input="$(cat)"

model="$(jq -r '.model.display_name // "?"' <<<"$input")"
dir="$(jq -r '.workspace.current_dir // .cwd // empty' <<<"$input")"
ctx="$(jq -r '.context_window.used_percentage // empty' <<<"$input")"

out="$model"
[ -n "$dir" ] && out="$out | ${dir##*/}"

if [ -n "$dir" ] && branch="$(git -C "$dir" --no-optional-locks branch --show-current 2>/dev/null)" && [ -n "$branch" ]; then
  out="$out | $branch"
fi

[ -n "$ctx" ] && out="$out | ctx ${ctx%.*}%"

printf '%s' "$out"
