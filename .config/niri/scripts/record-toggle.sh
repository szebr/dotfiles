#!/usr/bin/env bash
# Toggle screen recording with wf-recorder (Wayland-native, uses wlr-screencopy
# which niri supports). First press starts; second press stops and finalizes the
# .mp4 (wf-recorder writes a valid file only after it receives SIGINT).
#
# Usage:  record-toggle.sh [full|region]
#   full   - record the whole focused output (default)
#   region - drag-select an area first (needs `slurp`)
#
# Recordings land in ~/Videos. To also capture audio, add `-a` to the
# wf-recorder lines below (records the default sink/monitor).

set -u
outdir="$HOME/Videos"
mkdir -p "$outdir"

# Already recording? Stop and finalize.
if pgrep -x wf-recorder >/dev/null; then
    pkill -INT -x wf-recorder
    notify-send -t 3000 "Screen recording" "Stopped — saved to ~/Videos"
    exit 0
fi

mode="${1:-full}"
file="$outdir/recording-$(date +%Y-%m-%d-%H-%M-%S).mp4"

if [ "$mode" = "region" ]; then
    if ! command -v slurp >/dev/null; then
        notify-send -u critical "Screen recording" "Region mode needs 'slurp':  sudo apt install slurp"
        exit 1
    fi
    geom="$(slurp)" || exit 0   # user cancelled the selection
    notify-send -t 3000 "Screen recording" "Recording region — press the key again to stop"
    exec wf-recorder -g "$geom" -f "$file"
else
    notify-send -t 3000 "Screen recording" "Recording full screen — press the key again to stop"
    exec wf-recorder -f "$file"
fi
