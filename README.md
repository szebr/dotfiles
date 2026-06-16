# niri dotfiles

A complete [niri](https://github.com/YaLTeR/niri) desktop setup for a **Colemak**
keyboard, built around `Alt` + the **N / I / U / E** direction cluster, with a
matching Waybar, notifications, launcher, lock screen, and helper scripts.

Tested on Ubuntu 24.04 with niri 26.04.

![accent](https://img.shields.io/badge/accent-%23eba0ac-eba0ac) Catppuccin Mocha + salmon/maroon accent.

## What's included

| Path | What it is |
|------|------------|
| `.config/niri/config.kdl` | Main niri config (input, layout, blur, keybinds, window rules, autostart) |
| `.config/niri/scripts/` | `record-toggle.sh`, `dnd-toggle.sh`, `screenshot-region.sh` |
| `.config/waybar/` | Bar `config` + `style.css` + scripts (`niri-workspaces.sh`, `dnd.sh`) |
| `.config/mako/config` | Notification daemon theme + do-not-disturb mode |
| `.config/fuzzel/fuzzel.ini` | App launcher theme (translucent + blurred) |
| `.config/alacritty/alacritty.toml` | Terminal (background transparency) |
| `.config/swaylock/config` | Lock screen theme |
| `.local/share/applications/org.gnome.Settings.desktop` | Lets GNOME Settings launch under niri |

## Install

```bash
git clone <your-repo-url> ~/dotfiles
cd ~/dotfiles
./install.sh          # symlinks into $HOME (backs up anything it replaces)
# or:  COPY=1 ./install.sh   # copy instead of symlink
```

Then log into a niri session (or reload with the config-change notification).

## Dependencies

**Core:** `niri`, `waybar`, `fuzzel`, `mako`, `alacritty`, `swaylock`, `swayidle`,
`swaybg`, `nm-applet` (network-manager-gnome), `jq`, `wpctl` (wireplumber),
`polkit-gnome`.

**Helper tools used by keybinds / the bar:**

| Feature | Needs |
|---------|-------|
| Region screenshot to clipboard (`Ctrl+Shift+4`) | `grim`, `slurp`, `wl-clipboard` |
| Screen recording (`Alt+Shift+V`, `Alt+Ctrl+V`) | `wf-recorder` (+ `slurp` for region) |
| Brightness keys | `brightnessctl` (and be in the `video` group) |
| Caffeine button | none — Waybar's built-in `idle_inhibitor` |

On Ubuntu/Debian:

```bash
sudo apt install -y niri waybar fuzzel mako-notifier alacritty swaylock swayidle \
  swaybg network-manager-gnome jq wireplumber policykit-1-gnome \
  grim slurp wl-clipboard wf-recorder brightnessctl
sudo usermod -aG video "$USER"   # for brightnessctl; log out/in afterwards
```

**Nerd Font (required for the bar icons):** install any
[Nerd Font](https://www.nerdfonts.com/) — the configs use *JetBrainsMono Nerd Font*:

```bash
mkdir -p ~/.local/share/fonts && cd ~/.local/share/fonts
curl -fLO https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.zip
unzip -o JetBrainsMono.zip && fc-cache -f
```

**Wallpaper:** drop an image at `~/Pictures/Wallpapers/niri-wallpaper.png`
(or edit the `swaybg` line in `config.kdl`).

## Keybindings

Direction cluster (Colemak physical keys): `U` = up, `N`/`E`/`I` = left/down/right.

| Keys | Action |
|------|--------|
| `Alt + N/I/U/E` | **Focus** column left/right, workspace up/down |
| `Ctrl+Alt + N/I/U/E` | **Move** column / to workspace |
| `Alt+Shift + N/I/U/E` | **Resize** width (N/I) / height (U/E) |
| `Alt+Ctrl+Shift + N/I` | Consume/expel window into column |
| `Alt+Ctrl+Shift + U/E` | Focus window up/down within a column |
| `Alt + 1..9` / `Alt+Shift + 1..9` | Focus / move column to workspace N |
| `Alt + T` / `Alt + Return` | Terminal (alacritty) |
| `Ctrl + Space` / `Alt + D` | App launcher (fuzzel) |
| `Alt + Q` | Close window |
| `Alt + F` / `Alt+Shift + F` | Maximize column / fullscreen |
| `Alt + C` | Center column |
| `Alt + R` / `Alt+Shift + R` | Cycle preset column width / window height |
| `Alt + W` | Toggle tabbed column display |
| `Alt + O` | Overview |
| `Alt+Shift + Space` / `Alt+Ctrl + Space` | Float toggle / focus float↔tile |
| `Alt + Comma` / `Alt + Period` | Consume / expel window |
| `Alt + Home` / `Alt + End` | First / last column |
| `Print` / `Ctrl+Print` / `Alt+Print` | Screenshot (interactive / screen / window) |
| `Ctrl+Shift + 4` | Region screenshot → clipboard |
| `Alt+Shift + V` / `Alt+Ctrl + V` | Record screen / region (toggle) |
| `Alt+Shift + D` | Toggle Do Not Disturb |
| `Alt+Shift + L` | Lock screen |
| `Alt+Shift + Q` | Quit niri |
| `Alt+Shift + /` | Show hotkey overlay |

Volume / brightness use the `XF86*` media keys.

## Waybar

- **Left:** active workspace number + apps in it (icons, focused app highlighted).
- **Center:** clock.
- **Right:** caffeine (idle-inhibitor) · do-not-disturb · tray · brightness ·
  volume · network · battery.

The workspace module is event-driven and self-healing; the caffeine and DND
buttons are click-to-toggle.

## Notes

- Accent color `#eba0ac` appears in `config.kdl` (focus ring) and the Waybar
  files — change it there to re-theme.
- `org.gnome.Settings.desktop` spoofs `XDG_CURRENT_DESKTOP=GNOME` so GNOME
  Settings will launch under niri (many panels still won't apply — niri isn't
  GNOME).
- Caps Lock is remapped to Ctrl (`input.keyboard.xkb.options "ctrl:nocaps"`).
