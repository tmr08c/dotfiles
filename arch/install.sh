#!/usr/bin/env bash
#
# Install Arch packages: the tools shared with macOS (packages/common, using
# the Arch name in the second column when it differs) plus the Linux-only
# ones in arch/packages. Omarchy's counterpart to the Brewfile.

set -e

if ! command -v pacman >/dev/null 2>&1; then
  exit 0
fi

cd "$(dirname "$0")/.."

packages=$(
  {
    sed 's/#.*//' packages/common | awk 'NF { print ($2 != "" ? $2 : $1) }'
    sed 's/#.*//' arch/packages | awk 'NF { print $1 }'
  } | sort -u
)

if command -v omarchy-pkg-add >/dev/null 2>&1; then
  omarchy-pkg-add $packages
else
  sudo pacman -S --needed $packages
fi
