#!/bin/bash
# Node (through fnm), pnpm and Claude Code. Skips what is already installed.
set -euo pipefail

export PATH="$HOME/.local/bin:$HOME/.local/share/fnm:/opt/homebrew/bin:/usr/local/bin:$PATH"

if command -v fnm >/dev/null && ! fnm exec --using=default node --version >/dev/null 2>&1; then
  fnm install --lts
fi

# macOS gets pnpm from the Brewfile.
if [ "$(uname -s)" = Linux ]; then
  export PNPM_HOME="$HOME/.local/share/pnpm"
  if [ ! -x "$PNPM_HOME/bin/pnpm" ]; then
    # .zshrc already sets up PATH, so keep the installer out of it.
    curl -fsSL https://get.pnpm.io/install.sh | PNPM_NO_MODIFY_PATH=1 sh -
  fi
fi

if ! command -v claude >/dev/null; then
  curl -fsSL https://claude.ai/install.sh | bash
fi
