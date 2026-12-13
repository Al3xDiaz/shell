# Hyprland config backup

`~/.config/hypr` is not a git repo; it's installed from `caelestia-dots/caelestia`. These are
the files edited locally on top of that (the rest is untouched upstream):

- `hyprland/execs.lua` -> `~/.config/hypr/hyprland/execs.lua` (runs `steam-idle-inhibit`)
- `hyprland/keybinds.lua` -> same path (`kbExit`, `kbSteam` binds)
- `hyprland/rules.lua` -> same path (Steam client tag, idle inhibit on focus)
- `../hypr-variables.lua` -> `~/.config/hypr/variables.lua`
- `../hypr-vars.lua`, `../hypr-user.lua` -> `~/.config/caelestia/` (user overrides)
- `../steam-idle-inhibit` -> `~/.local/bin/steam-idle-inhibit` (must be executable)

After a dots update, re-check these against upstream: they were copied from a specific version.
