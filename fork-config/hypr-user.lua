-- Terminal: no blur, so the wallpaper shows through sharply (same look as game mode's
-- "blur off", without its other side effects: no animations/gaps/rounding/shadows changes).
hl.window_rule({ match = { class = "foot" }, no_blur = true })
