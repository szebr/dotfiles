#!/usr/bin/env bash
# Wayland region screenshot -> clipboard.
#   slurp   : drag-select a region (Esc cancels)
#   grim    : capture that region
#   wl-copy : put the PNG on the clipboard
set -u

geom="$(slurp)" || exit 0          # user pressed Esc / cancelled
[ -z "$geom" ] && exit 0

grim -g "$geom" - | wl-copy --type image/png
notify-send -t 2000 "Screenshot" "Region copied to clipboard"
