#!/bin/sh
# Set up this machine (macOS or Ubuntu/WSL) from this clone. Safe to rerun.
set -eu

repo=$(cd "$(dirname "$0")" && pwd)
PATH="$HOME/.local/bin:/opt/homebrew/bin:/usr/local/bin:$PATH"

if ! command -v chezmoi >/dev/null; then
  installer=$(curl -fsSL https://get.chezmoi.io)
  sh -c "$installer" -- -b "$HOME/.local/bin"
fi

exec chezmoi init --apply --source="$repo"
