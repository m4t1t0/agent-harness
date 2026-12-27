#!/usr/bin/env bash
# Install this repo's slash-command wrappers into an OpenCode project (or globally with -g).
#
# Usage: ./install-commands.sh [name ...]   (no arguments = all commands)
#        -g                                install globally into ~/.config/opencode/commands/
#
# Each <name> may be a command name (the .md file) or the skill it wraps
# (declared in the command file's frontmatter with `skill: <skill-id>`).
# Skills without a command are reported and skipped.
set -euo pipefail

dest=".opencode/commands"
if [ "${1:-}" = "-g" ]; then
  dest="$HOME/.config/opencode/commands"
  shift
fi
src="$(cd "$(dirname "$0")" && pwd)/.opencode/commands"

# Print the `skill:` value from a command file's frontmatter, if any.
skill_of() {
  awk 'BEGIN{fm=0} NR==1 && $0=="---" {fm=1; next} fm && $0=="---" {exit} fm && /^skill:/ {sub(/^skill:[ \t]*/, ""); print; exit}' "$1"
}

mkdir -p "$dest"
if [ "$#" -eq 0 ]; then
  set -- "$src"/*.md
fi

status=0
for arg in "$@"; do
  name="$arg"
  file=""
  if [ -f "$arg" ]; then
    file="$arg"
    name="$(basename "$arg" .md)"
  elif [ -f "$src/$arg.md" ]; then
    file="$src/$arg.md"
  else
    for f in "$src"/*.md; do
      if [ "$(skill_of "$f")" = "$arg" ]; then
        file="$f"
        name="$(basename "$f" .md)"
        break
      fi
    done
  fi
  if [ -z "$file" ]; then
    echo "No command for '$arg' (the skill exists but no wrapper declares it)" >&2
    status=1
    continue
  fi
  cp "$file" "$dest/$name.md"
  echo "Installed /$name -> $dest/$name.md"
done
exit "$status"
