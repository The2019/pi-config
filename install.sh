#!/usr/bin/env bash
# Symlink this repo's pi config into ~/.pi/agent and ~/.agents/skills
set -euo pipefail
DIR="$(cd "$(dirname "$0")" && pwd)"
mkdir -p ~/.pi/agent ~/.agents/skills
for f in settings.json extensions themes; do
  target=~/.pi/agent/$f
  [ -e "$target" ] && [ ! -L "$target" ] && mv "$target" "$target.bak"
  ln -sfn "$DIR/agent/$f" "$target"
done
for s in "$DIR"/skills/*; do
  ln -sfn "$s" ~/.agents/skills/"$(basename "$s")"
done
echo "pi config linked."
