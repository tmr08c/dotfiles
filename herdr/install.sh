#!/usr/bin/env bash
#
# Install the Herdr app (with herdr-core, the `hc` CLI the phone app talks to
# over SSH). It isn't in Homebrew or the AUR, so this uses Herdr's own
# installer, which handles both macOS and Linux. Skipped once `hc` exists;
# the app updates itself after that.

set -e

if command -v hc >/dev/null 2>&1; then
  exit 0
fi

echo "› installing Herdr app"
curl -fsSL https://releases.herdr.dev/app/install.sh | sh
