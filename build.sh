#!/usr/bin/env bash
# Builds self-contained mode prompts: modes/<mode>.md = header + src/_preamble.md + src/modes/<mode>.md
# Edit files under src/, then run ./build.sh. Never edit modes/ by hand.
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p modes
for body in src/modes/*.md; do
  mode="$(basename "$body" .md)"
  {
    printf 'You are in **%s** mode.\n\n' "$mode"
    cat src/_preamble.md
    printf '\n---\n\n'
    cat "$body"
  } > "modes/$mode.md"
done
echo "Built $(ls modes/*.md | wc -l) mode prompts."
