#!/usr/bin/env bash
#
# Omarchy-only setup that isn't a package or a config file. Does nothing on
# other systems.

set -e

if ! command -v omarchy-default-editor >/dev/null 2>&1; then
  exit 0
fi

# Make Omarchy's editor launcher open Emacs too. This deliberately doesn't use
# `omarchy install editor emacs`: that installs the AUR omarchy-emacs package,
# whose init.el would clash with Doom in ~/.config/emacs.
if command -v emacs >/dev/null 2>&1 && [ "$(omarchy-default-editor)" != "emacs" ]; then
  echo "› omarchy default editor emacs"
  omarchy-default-editor emacs
fi

# Put ~/.dotfiles/bin first on PATH for bash, which Omarchy uses until zsh owns
# the PATH (zsh/path.zsh). It has to come before /usr/bin: Graphviz installs
# its own `dot` there. Remove this once zsh is the shell.
bashrc="$HOME/.bashrc"
if [ -f "$bashrc" ] && ! grep -qF '.dotfiles/bin' "$bashrc"; then
  printf '\n# Dotfiles scripts (bin/dot, etc.). First, so `dot` is not Graphviz'"'"'s /usr/bin/dot.\nexport PATH="$HOME/.dotfiles/bin:$PATH"\n' >>"$bashrc"
fi
