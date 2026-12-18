#!/usr/bin/env bash

# Install keybindings (Homebrew only; zshrc loads them via `fzf --zsh` anyway)
if [ -x /opt/homebrew/opt/fzf/install ]; then
  /opt/homebrew/opt/fzf/install --all
fi
