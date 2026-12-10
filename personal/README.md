# Personal Omarchy config

One user's overlay on stock Omarchy 4.6 (ThinkPad X13s, Snapdragon), kept apart from the Omarchy source. Nothing here is read by Omarchy from this repository: copy files to `~/.config/` to use them.

| Directory | Goes to | What it is |
|---|---|---|
| `hypr/` | `~/.config/hypr/` | Keybindings (`o.rebind`, vim HJKL focus/move/resize, Super+Space launcher), window rules, monitor scale, input |
| `omarchy/shell.json`, `omarchy/extensions/` | `~/.config/omarchy/` | Bar layout and menu extension |
| `omarchy/keyboard-layouts` | `~/.config/omarchy/keyboard-layouts` | EurKEY layout (Omarchy reads it to decide whether Right Alt is AltGr) |
| `omarchy/themed/*.tpl` | `~/.config/omarchy/themed/` | Templates that theme apps Omarchy does not cover (Vesktop, Zen, cava, fzf, Antigravity, Hermes desktop, Dark Reader) |
| `omarchy/hooks/theme-set.d/` | `~/.config/omarchy/hooks/theme-set.d/` | Hook that copies the rendered templates into each app's config on every theme change |

Plugins, backups and per-machine state are left out. The hook's destinations are specific to one machine, so read it before running it.
