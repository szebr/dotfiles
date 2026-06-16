#!/usr/bin/env bash
# Symlink these dotfiles into $HOME. Existing files are backed up to
# ~/.dotfiles-backup-<timestamp>/ before being replaced.
#
# Usage:
#   ./install.sh            # symlink everything
#   COPY=1 ./install.sh     # copy instead of symlink (no live link to the repo)
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP="$HOME/.dotfiles-backup-$(date +%Y%m%d-%H%M%S)"
COPY="${COPY:-0}"

# Files to link, relative to both the repo root and $HOME.
files=(
  ".config/niri/config.kdl"
  ".config/niri/scripts/record-toggle.sh"
  ".config/niri/scripts/dnd-toggle.sh"
  ".config/niri/scripts/screenshot-region.sh"
  ".config/waybar/config"
  ".config/waybar/style.css"
  ".config/waybar/niri-workspaces.sh"
  ".config/waybar/dnd.sh"
  ".config/mako/config"
  ".config/fuzzel/fuzzel.ini"
  ".config/alacritty/alacritty.toml"
  ".config/swaylock/config"
  ".local/share/applications/org.gnome.Settings.desktop"
)

link_one() {
  local rel="$1" src="$REPO/$1" dst="$HOME/$1"
  mkdir -p "$(dirname "$dst")"
  if [ -e "$dst" ] || [ -L "$dst" ]; then
    mkdir -p "$BACKUP/$(dirname "$rel")"
    mv "$dst" "$BACKUP/$rel"
    echo "  backed up existing $rel"
  fi
  if [ "$COPY" = "1" ]; then
    cp "$src" "$dst"; echo "  copied   $rel"
  else
    ln -s "$src" "$dst"; echo "  linked   $rel"
  fi
}

echo "Installing dotfiles from $REPO"
for f in "${files[@]}"; do link_one "$f"; done

# Make all scripts executable.
chmod +x "$REPO"/.config/niri/scripts/*.sh "$REPO"/.config/waybar/*.sh 2>/dev/null || true

[ -d "$BACKUP" ] && echo "Backups saved to: $BACKUP"
echo "Done. See README.md for required packages, the Nerd Font, and the wallpaper."
