-- Personal keybindings on top of Omarchy's defaults (ported from the HyDE setup, 9 Dec 2026).
-- Rule of the merge: your HyDE muscle memory wins on the keys you used daily (vim-style HJKL,
-- launchers, screenshots, scratchpad); Omarchy keeps everything you never bound, and the Omarchy
-- actions that lost their key move to a free one (listed at the end).
-- See every binding: omarchy menu keybindings --print   |   Super + F1 opens the list.

-- Move a floating window by pixels, a tiled one by swapping (HyDE behaviour).
local function move_window(dir, pix)
	local lut = { l = { -1, 0 }, r = { 1, 0 }, u = { 0, -1 }, d = { 0, 1 } }
	local m = lut[dir]
	return function()
		local win = hl.get_active_window()
		if win and win.floating then
			hl.dispatch(hl.dsp.window.move({ x = m[1] * pix, y = m[2] * pix, relative = true }))
		else
			hl.dispatch(hl.dsp.window.move({ direction = dir }))
		end
	end
end

-- Vim-style focus, move and resize (HyDE). Omarchy used J/K/L for split, keybinding help, layout.
o.rebind("SUPER + H", "Focus left", hl.dsp.focus({ direction = "l" }))
o.rebind("SUPER + J", "Focus down", hl.dsp.focus({ direction = "d" }))
o.rebind("SUPER + K", "Focus up", hl.dsp.focus({ direction = "u" }))
o.rebind("SUPER + L", "Focus right", hl.dsp.focus({ direction = "r" }))
o.rebind("SUPER + SHIFT + H", "Move window left", move_window("l", 30), { repeating = true })
o.rebind("SUPER + SHIFT + J", "Move window down", move_window("d", 30), { repeating = true })
o.rebind("SUPER + SHIFT + K", "Move window up", move_window("u", 30), { repeating = true })
o.rebind("SUPER + SHIFT + L", "Move window right", move_window("r", 30), { repeating = true })
o.rebind(
	"SUPER + ALT + H",
	"Resize left",
	hl.dsp.window.resize({ x = -30, y = 0, relative = true }),
	{ repeating = true }
)
o.rebind(
	"SUPER + ALT + J",
	"Resize down",
	hl.dsp.window.resize({ x = 0, y = 30, relative = true }),
	{ repeating = true }
)
o.rebind(
	"SUPER + ALT + K",
	"Resize up",
	hl.dsp.window.resize({ x = 0, y = -30, relative = true }),
	{ repeating = true }
)
o.rebind(
	"SUPER + ALT + L",
	"Resize right",
	hl.dsp.window.resize({ x = 30, y = 0, relative = true }),
	{ repeating = true }
)

-- Workspaces relative to the current one (HyDE). Omarchy had lock and hardware menu on Ctrl+L/H.
o.rebind("SUPER + CTRL + H", "Previous workspace", hl.dsp.focus({ workspace = "r-1" }))
o.rebind("SUPER + CTRL + L", "Next workspace", hl.dsp.focus({ workspace = "r+1" }))
o.rebind("SUPER + CTRL + J", "First empty workspace", hl.dsp.focus({ workspace = "empty" }))
o.rebind("SUPER + CTRL + ALT + H", "Move window to previous workspace", hl.dsp.window.move({ workspace = "r-1" }))
o.rebind("SUPER + CTRL + ALT + L", "Move window to next workspace", hl.dsp.window.move({ workspace = "r+1" }))

-- Window state (HyDE): Super+F maximise, Super+Shift+F real full screen.
o.rebind("SUPER + F", "Maximise", hl.dsp.window.fullscreen({ mode = "maximized" }))
o.rebind("SUPER + SHIFT + F", "Full screen", hl.dsp.window.fullscreen({ mode = "fullscreen" }))
o.rebind("SUPER + SHIFT + W", "Kill window (click)", "hyprctl kill")
o.rebind("ALT + F4", "Close window", hl.dsp.window.close())
o.rebind("SUPER + Z", "Move window (hold)", hl.dsp.window.drag(), { mouse = true })
o.rebind("SUPER + SHIFT + S", "Move window to scratchpad", hl.dsp.window.move({ workspace = "special:scratchpad" }))

-- Launchers (HyDE keys, Omarchy targets).
-- o.rebind("SUPER + SPACE", "Apps", { ipc = "omarchy.dock.apps" })
-- o.rebind("SUPER + ALT + SPACE", "Omarchy menu", { menu = "root" })
o.rebind("SUPER + E", "File manager", { omarchy = "files" })
o.rebind("SUPER + B", "Browser", { omarchy = "browser" })
o.rebind("SUPER + N", "Editor", { omarchy = "editor" })
o.rebind("SUPER + SHIFT + Q", "System menu", { menu = "system" })
o.rebind("SUPER + SHIFT + A", "Theme menu", { menu = "theme" })
o.rebind("SUPER + ALT + W", "Background switcher", { menu = "background" })
o.bind_toggle("CTRL + ALT + W", "Toggle top bar", "bar")
-- Ctrl+Alt+Del opened the system monitor on HyDE; Omarchy's "close all windows" there is too easy to hit.
o.rebind("CTRL + ALT + DELETE", "Activity", { tui = "btop" })

-- Screenshots (HyDE keys).
o.rebind("SUPER + P", "Screenshot", "omarchy-capture-screenshot")
o.rebind("SUPER + ALT + P", "Screenshot", "omarchy-capture-screenshot")

-- X13s: the EC keys (F4 mic mute, F7-F12) need kernel patch K1; until then mic mute lives here.
o.rebind("SUPER + CTRL + M", "Mute microphone", "omarchy-audio-input-mute", { locked = true })

-- Omarchy actions that lost their key, moved to a free one.
o.rebind("SUPER + F1", "Keybindings", { menu = "learn.keybindings" })
o.rebind("SUPER + Y", "Toggle window split", hl.dsp.layout("togglesplit"))
o.rebind("SUPER + U", "Cycle workspace layout", "omarchy-hyprland-workspace-layout-toggle")
o.rebind("SUPER + ALT + U", "Cycle workspace layout back", "omarchy-hyprland-workspace-layout-toggle back")
o.rebind("SUPER + CTRL + ESCAPE", "Lock system", "omarchy-system-lock")
o.rebind("SUPER + CTRL + ALT + K", "Tmux keybindings", "omarchy-menu-tmux-keybindings")
-- Audio panel comes from the ssupt.audio-control plugin, which replaces omarchy.audio.
o.rebind("SUPER + CTRL + A", "Audio", { panel = "ssupt.audio-control" })
-- Not moved (still reachable from the Omarchy menu): hardware menu (was Super+Ctrl+H), ChatGPT
-- (Super+Shift+A), Google Maps (Super+Shift+S), Omawrite (Super+Shift+W), calculator (XF86Calculator).
-- Kept as Omarchy has it: Super+Return terminal, Super+X universal cut, Super+Ctrl+P power panel,
-- Super+W / Super+Q close, Super+T float, Super+S scratchpad, Alt+Tab, Print.
