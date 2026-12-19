#!/bin/bash
# Before the first apply, copy whatever this repo is about to overwrite.
set -euo pipefail

backup="$HOME/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)"
for f in .zshrc .gitconfig .config/git/ignore .config/nvim .config/fish \
  .config/ghostty .config/aerospace; do
  if [ -e "$HOME/$f" ]; then
    mkdir -p "$backup/$(dirname "$f")"
    cp -RL "$HOME/$f" "$backup/$f"
    echo "Backed up ~/$f to $backup/$f"
  fi
done
