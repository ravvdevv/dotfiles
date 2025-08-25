#!/bin/bash
# Raven's Dotfiles Installer

set -e

DOTDIR="$(cd "$(dirname "$0")" && pwd)"
HOMEDIR="$HOME"

echo "🍚 Installing Raven's dotfiles..."

# btop config
mkdir -p "$HOMEDIR/.config/btop"
cp "$DOTDIR/config/btop/btop.conf" "$HOMEDIR/.config/btop/btop.conf"
mkdir -p "$HOMEDIR/.config/btop/themes"
cp "$DOTDIR/config/btop/themes/"*.theme "$HOMEDIR/.config/btop/themes/"
echo "  ✓ btop config + themes installed"

# Hyprland config
mkdir -p "$HOMEDIR/.config/hypr"
cp "$DOTDIR/config/hypr/variables.lua" "$HOMEDIR/.config/hypr/variables.lua"
cp "$DOTDIR/config/hypr/keybinds.lua" "$HOMEDIR/.config/hypr/keybinds.lua"
echo "  ✓ Hyprland config installed"

# Local scripts
mkdir -p "$HOMEDIR/.local/bin"
cp "$DOTDIR/local/btop-launcher" "$HOMEDIR/.local/bin/btop-launcher"
chmod +x "$HOMEDIR/.local/bin/btop-launcher"
cp "$DOTDIR/local/clock" "$HOMEDIR/.local/bin/clock"
chmod +x "$HOMEDIR/.local/bin/clock"
echo "  ✓ Local scripts installed"

# Bashrc
cp "$DOTDIR/.bashrc" "$HOMEDIR/.bashrc"
echo "  ✓ .bashrc installed"

echo ""
echo "🔄 Reload your shell: source ~/.bashrc"
echo "Or restart terminal for all aliases to take effect."