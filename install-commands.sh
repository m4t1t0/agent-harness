#!/usr/bin/env bash
# Install this repo's slash-command wrappers into an OpenCode project (or globally with -g).
# Usage: ./install-commands.sh [command ...]   (no arguments = all commands)
set -euo pipefail

dest=".opencode/commands"
if [ "${1:-}" = "-g" ]; then
  dest="$HOME/.config/opencode/commands"
  shift
fi
src="$(cd "$(dirname "$0")" && pwd)/.opencode/commands"

if [ "$#" -eq 0 ]; then
  set -- "$src"/*.md
fi

mkdir -p "$dest"
for cmd in "$@"; do
  name="$(basename "$cmd" .md)"
  if [ ! -f "$src/$name.md" ]; then
    echo "Unknown command: $name" >&2
    echo "Available: $(ls "$src" | sed 's/\.md$//' | tr '\n' ' ')" >&2
    exit 1
  fi
  cp "$src/$name.md" "$dest/$name.md"
  echo "Installed /$name -> $dest/$name.md"
done
