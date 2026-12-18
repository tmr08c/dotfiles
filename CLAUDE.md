# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Repository Structure

This is a dotfiles repository for managing system configuration files on macOS and Omarchy (Arch Linux), organized topically. Each technology/tool has its own directory with specific configurations:

- `agents/` - Clones the private `tmr08c/agents` repo to `~/.agents` and links its skills
- `arch/` - Linux-only Arch packages and their installer (reads `packages/common` too)
- `bin/` - Executable scripts (added to PATH)
- `config.symlink/` - Files linked individually into `~/.config/` (includes `hypr/input.lua`, e.g. Caps Lock as Control)
- `emacs/` - Doom Emacs configuration
- `ghostty/` - Ghostty terminal settings shared by macOS and Omarchy
- `git/` - Git configuration and aliases
- `homebrew/` - macOS package management
- `macos/` - macOS-specific settings
- `omarchy/` - Omarchy-only setup that isn't a package or config file (e.g. default editor, and shell plugins pinned in `omarchy/plugins`)
- `packages/common` - CLI tools installed on both platforms (read by the Brewfile and `arch/install.sh`)
- `zsh/` - Zsh shell configuration (primary shell)

## Key Components

- Files ending in `.symlink` get symlinked to `$HOME` as hidden files
- Each tracked file under `config.symlink/` is symlinked to the same path under `~/.config/` (not the directory as a whole, since Omarchy and other apps keep their own files there)
- Omarchy owns several configs (e.g. `~/.config/ghostty/config`, `~/.config/mise/config.toml`) and its migrations edit them in place; share settings by including a file from this repo rather than replacing them
- Files ending in `.zsh` are automatically loaded into shell environments
- `path.zsh` files are loaded first to configure PATH
- `completion.zsh` files are loaded last for shell completions
- `install.sh` files run when executing `script/install` (`bin/dot` and `script/bootstrap` both end by running it; `bin/dot` skips the macOS-only steps on Linux)
- `script/link` links the `*.symlink` and `config.symlink/` files: `bin/dot` runs it to link new files and warn about conflicts, and `script/bootstrap` runs it with `--interactive` to resolve them

## Common Commands

### Installation

```bash
# Clone and set up dotfiles
git clone https://github.com/tmr08c/dotfiles.git ~/.dotfiles
cd ~/.dotfiles
script/bootstrap

# Update dotfiles and system dependencies
bin/dot
```

### Editing Dotfiles

```bash
# Open dotfiles for editing
bin/dot -e
```

### Shell Management

```bash
# Reload shell configuration
reload!

# Navigate to project directories
c [project-name]
```

### Emacs

```bash
# Start Emacs 
emacs

# Run Doom Emacs commands (when installed)
doom sync  # Synchronize packages
doom doctor  # Check for problems

# Doom lives in ~/.config/emacs, pinned to the commit in emacs/doom-version.
# To upgrade: doom upgrade, then write the new HEAD to emacs/doom-version
```

## Development Environment

The dotfiles provide an optimized development environment with:

1. **Shell**: Zsh with custom prompt showing git status
2. **Version Control**: Git with extensive aliases
3. **Editors**: Doom Emacs (primary editor, also `$EDITOR` via `emacsclient`); Omarchy's own Neovim config is left untouched on Linux
4. **Package Management**:
   - Homebrew for system packages on macOS
   - pacman (via `omarchy-pkg-add`) on Omarchy
   - mise for language versions
5. **Terminal Tools**:
   - fzf for fuzzy finding
   - eza for enhanced directory listings
   - tmux, using Omarchy's tmux.conf on both platforms with personal overrides (Ctrl-b prefix, vim-style pane movement) in `config.symlink/tmux/personal.conf`
   - Ghostty terminal
   - bat for syntax-highlighted file viewing

## File Organization

The repository uses a modular approach where:

1. Each tool/technology has its own directory
2. Configuration is symlinked from ~/.dotfiles to $HOME
3. Shell functions and aliases are loaded automatically from topic directories

## Extension

To add new functionality:

1. Create a new topic directory for your tool/technology
2. Add `.zsh` files for shell integration
3. Add `.symlink` files for configurations that belong in $HOME
4. Add `install.sh` script if installation steps are needed