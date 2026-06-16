#!/usr/bin/env bash
# Waybar custom module: shows a bell icon reflecting mako do-not-disturb state.
# Outputs JSON (text + class + tooltip) so style.css can color it.
#   bell        (U+F0F3) = notifications ON
#   bell-slash  (U+F1F6) = do-not-disturb (muted)
set -u

if makoctl mode 2>/dev/null | grep -qx "do-not-disturb"; then
    printf '{"text":"%s","class":"dnd","tooltip":"Do Not Disturb ON \u2014 click to unmute"}\n' "$(printf '\uf1f6')"
else
    printf '{"text":"%s","class":"active","tooltip":"Notifications on \u2014 click to mute"}\n' "$(printf '\uf0f3')"
fi
