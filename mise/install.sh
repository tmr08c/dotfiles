#!/bin/sh

if ! command -v mise > /dev/null 2>&1; then
    echo "mise not found, skipping setup"
    exit 0
fi

echo "Setting up mise"

# Shared settings live in a conf.d file linked from the dotfiles (config.toml
# stays per-machine); mise ignores conf.d files until they're trusted
shared_config="$HOME/.config/mise/conf.d/dotfiles.toml"
if [ -e "$shared_config" ]; then
    mise trust "$shared_config"
fi

tools="erlang elixir go java julia node python ruby rust zig"
for tool in $tools; do
    echo "Installing latest $tool"
    mise use --global "$tool@latest"
done

exit 0
