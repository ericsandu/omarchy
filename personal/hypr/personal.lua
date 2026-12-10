-- Personal settings carried over from the HyDE setup (9 Dec 2026). Loaded after Omarchy's defaults.

hl.config({
  input = {
    sensitivity = 0,
    accel_profile = "adaptive",
    touchpad = {
      natural_scroll = true,
      disable_while_typing = false,
    },
  },
  misc = {
    enable_swallow = false,
    render_unfocused_fps = 90,
  },
})

-- Godot Quest VR test runner (server-driven render node): workspace 10, silent, unthrottled.
hl.window_rule({
  name = "godot_vr_runner",
  match = {
    class = ".*[Qq]uest.*|.*[Gg]odot.*",
    initial_class = ".*[Qq]uest.*|.*[Gg]odot.*",
  },
  workspace = "10 silent",
  fullscreen = true,
  no_initial_focus = true,
  idle_inhibit = "always",
  render_unfocused = true,
})

-- JetBrains dropdowns flicker when they take focus.
hl.window_rule({
  no_initial_focus = true,
  match = { class = "^(.*jetbrains.*)$", title = "^(win[0-9]+)$" },
})

-- Small utility windows float.
hl.window_rule({
  float = true,
  match = { class = "^(Signal|com.github.rafostar.Clapper|app.drey.Warp|net.davidotek.pupgui2|yad|eog)$" },
})
hl.window_rule({
  float = true,
  match = { title = "^(Friends List|Steam Settings)$" },
})
hl.window_rule({
  float = true,
  size = "(monitor_w*0.5) (monitor_h*0.5)",
  match = { initial_title = "^(Image Editor)$", class = "^(blender)$" },
})

-- Disable floating-window titlebars (hyprbars): they glitch while dragging. Remove this block once fixed upstream.
-- Omarchy re-enables the plugin after this file loads, so hide the bar per window instead.
hl.window_rule({ match = { class = ".*" }, ["hyprbars:no_bar"] = true })
