#!/bin/sh
#
# Agent skills
#
# Skills and agent tooling live in a private repo cloned to ~/.agents, because
# this repo is public. Its own install.sh links them into ~/.claude.

dir="${AGENTS_DIR:-$HOME/.agents}"
repo="${AGENTS_REPO:-git@github.com:tmr08c/agents.git}"

if [ ! -d "$dir/.git" ]; then
  echo "› cloning agent skills into $dir"
  mkdir -p "$dir"
  if ! { git -C "$dir" init -q -b main &&
    { git -C "$dir" remote get-url origin >/dev/null 2>&1 || git -C "$dir" remote add origin "$repo"; } &&
    git -C "$dir" fetch -q origin main &&
    git -C "$dir" checkout -q -B main --track origin/main; }; then
    rm -rf "$dir/.git"
    echo "  skipped agent skills: could not get $repo"
    exit 0
  fi
fi

git -C "$dir" pull -q --ff-only || echo "  agent skills not updated: check $dir"

"$dir/install.sh"

highlight="$dir/skills/verify-flow/highlight"
if [ -f "$highlight/package-lock.json" ]; then
  npm ci --prefix "$highlight" --no-audit --no-fund --loglevel=error ||
    echo "  skipped verify-flow highlighting: npm ci failed in $highlight"
fi
