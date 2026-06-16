#!/usr/bin/env bash
# Active niri workspace: its number, then every window IN VISUAL ORDER
# (left->right columns, top->bottom within a column, via
# layout.pos_in_scrolling_layout). Each window = <icon> name; the focused
# window is highlighted. Floating windows are appended at the end.
#
# EVENT-DRIVEN + self-healing: paints once immediately, then repaints on every
# niri event (focus/open/close/workspace) for instant updates. An outer retry
# loop reconnects the event stream if it isn't ready yet at login or if niri
# restarts, so the module never ends up permanently blank. Configure the waybar
# module as a CONTINUOUS exec (no "interval"; keep a "restart-interval" as a
# last-resort safety net).
#
# Icons are stored as Unicode CODEPOINTS (Nerd Font) and rendered with jq's
# `implode`, so this file stays pure-ASCII (editors/tools can't strip glyphs).
# Requires a Nerd Font in style.css. To add an app: find its id with
#   niri msg --json windows | jq '.[].app_id'
# take the lowercased last component, and map it to a Nerd Font codepoint
# (decimal) below. 62160 (U+F2D0) is the fallback.

render() {
  local wins
  wins="$(niri msg --json windows 2>/dev/null)"
  [ -z "$wins" ] && wins="[]"

  niri msg --json workspaces 2>/dev/null | jq -r --argjson wins "$wins" '
    def esc: gsub("&";"&amp;") | gsub("<";"&lt;") | gsub(">";"&gt;");
    def codepoints:
      {
        "alacritty":61728, "kitty":61728, "foot":61728, "wezterm":61728, "ghostty":61728,
        "zen":62057, "firefox":62057, "firefox-esr":62057, "librewolf":62057,
        "chromium":62056, "google-chrome":62056, "brave-browser":62056,
        "nautilus":61563, "thunar":61563, "nemo":61563, "files":61563,
        "code":61729, "code-oss":61729, "cursor":61729,
        "discord":984687, "slack":61848, "telegram":62150, "telegramdesktop":62150,
        "spotify":61884, "mpv":61501, "vlc":61501,
        "thunderbird":61664, "gimp":61948, "obsidian":61485, "steam":61878,
        "fuzzel":61442, "pavucontrol":61480
      };
    def icon($a): [ (codepoints[$a] // 62160) ] | implode;
    # small gap (space + U+2009 THIN SPACE) so the icon is not jammed into text
    def gap: " " + ([8201] | implode);

    ( map(select(.is_focused)) | .[0] ) as $ws
    | ( $wins
        | map(select(.workspace_id == ($ws.id // -1)))
        | sort_by( .layout.pos_in_scrolling_layout // [99999, 0] )
        | map(
            ((.app_id // "window") | ascii_downcase | split(".") | last) as $a
            | icon($a) as $ic
            | ($a | esc) as $label
            | if .is_focused
              then "<span bgcolor=\"#313244\" color=\"#eba0ac\" weight=\"bold\"> \($ic)\(gap)<small>\($label)</small> </span>"
              else "<span color=\"#7f849c\">\($ic)\(gap)<small>\($label)</small></span>"
              end
          )
        | join("  ")
      ) as $apps
    | "<span bgcolor=\"#eba0ac\" color=\"#1e1e2e\" weight=\"bold\"> \($ws.idx // 0) </span>  " + $apps'
}

# Paint immediately so the module is populated even before the first event
# (and even on the very first frame at login).
render

# Repaint on every niri event. If the event stream can't be opened yet (socket
# not ready at login) or drops (niri config reload / restart), the inner loop
# ends; we repaint and retry after a short pause. This is what makes startup
# reliable -- it just keeps reconnecting until niri is up.
while true; do
  niri msg event-stream 2>/dev/null | while read -r _event; do
    render
  done
  render
  sleep 1
done
