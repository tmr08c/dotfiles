#!/bin/sh
#
# Homebrew
#
# This installs some of the common dependencies needed (or at least desired)
# using Homebrew.

# Homebrew is macOS-only here; Omarchy uses pacman (see arch/install.sh)
if test "$(uname)" != "Darwin"
then
  exit 0
fi

# Check for Homebrew
if test ! $(which brew)
then
  echo "  Installing Homebrew for you."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

  # Add to PATH for current shell environment
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

exit 0
