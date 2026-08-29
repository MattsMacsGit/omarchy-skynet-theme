# Omarchy Skynet Theme

A smoked-glass [Omarchy](https://omarchy.org) theme with ice-cyan rims, chrome machines, and red optics. For Omarchy Quattro.

![Skynet preview](preview.png)

## Install

```bash
omarchy theme install https://github.com/MattsMacsGit/omarchy-skynet-theme
```

Or *Install > Style > Theme* in the Omarchy menu (`Super + Space`) and paste that URL.

## Palette

| Role | Hex |
| --- | --- |
| Background | `#0b1220` |
| Dark background | `#070c16` |
| Darker background | `#04080f` |
| Lighter background | `#162033` |
| Foreground | `#e8f1fb` |
| Accent | `#7ecfff` |
| Red | `#ff7b8e` |
| Selection | `#1a2a40` |
| Muted | `#5c708c` |

Full ANSI palette in [`colors.toml`](colors.toml). Icons are `Yaru-blue`. Keyboard RGB is ice cyan.

## Backgrounds

Still wallpapers in `backgrounds/`. Cycle them with `Super + Ctrl + Space`.

Wallpapers that have a pair in `eyes-off/` can dim the red optics when the desktop is fully visible. That toggle is driven from `hyprland.lua` plus the `skynet-eyes` script.

## Full compositor look

`omarchy theme install` keeps colours, wallpapers, shell, icons, and unlock art. It drops `hyprland.lua` from any cloned extra theme, so the squircle glass, inner glow, and red-optic toggle do not apply by default.

To turn those on after install:

```bash
rm -rf ~/.config/omarchy/themes/skynet/.git
omarchy theme set skynet
```

That treats the theme as your own copy. You lose `omarchy theme update` for this theme; pull new files from the repo by hand if you want them.

## Fan work

Skynet and Terminator are owned by their respective rights holders. This is unofficial fan work, not affiliated with or endorsed by them.
