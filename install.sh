#!/usr/bin/env bash
# Dotfiles symlink installer
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}"

mkdir -p "$CONFIG_DIR"

configs=(
    "hypr"
    "kitty"
    "rofi"
    "waybar"
    "mako"
    "wallust"
    "wlogout"
    "fastfetch"
    "btop"
    "swappy"
)

echo "Setting up symlinks from $DOTFILES_DIR to $CONFIG_DIR..."

for app in "${configs[@]}"; do
    target="$DOTFILES_DIR/$app"
    link="$CONFIG_DIR/$app"
    if [ -d "$target" ]; then
        if [ -L "$link" ] || [ -e "$link" ]; then
            rm -rf "$link"
        fi
        ln -s "$target" "$link"
        echo "  [OK] ~/.config/$app -> ~/dotfiles/$app"
    else
        echo "  [SKIP] $target not found"
    fi
done

echo "Dotfiles installed successfully!"
