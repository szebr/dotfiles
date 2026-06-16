#!/usr/bin/env bash
# Toggle mako "do-not-disturb" mode (defined in ~/.config/mako/config as
# [mode=do-not-disturb] invisible=1). When on, notifications are hidden.
set -u

if makoctl mode | grep -qx "do-not-disturb"; then
    makoctl mode -r do-not-disturb >/dev/null
    # Visibility is back, so this confirmation will actually show.
    notify-send -t 2000 "Notifications" "Do Not Disturb OFF"
else
    # Notify FIRST, then enable DND -- otherwise the confirmation is suppressed.
    notify-send -t 1500 "Notifications" "Do Not Disturb ON"
    sleep 0.2
    makoctl mode -a do-not-disturb >/dev/null
fi
