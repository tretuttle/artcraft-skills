#!/usr/bin/env bash
# Copy every skill in this repo into every agent's global skills folder. Real copies, never symlinks:
# Antigravity and Gemini cannot read symlinked skills.
set -euo pipefail
repo="$(cd "$(dirname "$0")/.." && pwd)"
targets=(
  "$HOME/.claude/skills"
  "$HOME/.cursor/skills"
  "$HOME/.grok/skills"
  "$HOME/.agents/skills"
  "$HOME/.config/opencode/skills"
  "$HOME/.gemini/skills"
  "$HOME/.gemini/antigravity/skills"
  "$HOME/.gemini/antigravity-cli/skills"
  "$HOME/.gemini/config/skills"
)
skills=()
for d in "$repo"/*/; do [ -f "$d/SKILL.md" ] && skills+=("$(basename "$d")"); done
[ "${#skills[@]}" -gt 0 ] || { echo "no skills found in $repo" >&2; exit 1; }
for t in "${targets[@]}"; do
  mkdir -p "$t"
  for s in "${skills[@]}"; do
    rm -rf "${t:?}/$s"
    cp -R "$repo/$s" "$t/$s"
  done
  echo "installed ${#skills[@]} skills -> $t"
done
