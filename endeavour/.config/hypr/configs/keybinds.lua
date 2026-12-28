-- ~/.config/hypr/configs/keybinds.lua
local mod = _G.vars.mod
local mod2 = _G.vars.mod2
local script_dir = _G.vars.script_dir
local terminal = _G.vars.terminal
local browser = _G.vars.browser
local fileManager = _G.vars.fileManager
local roficonf = os.getenv("HOME") .. "/.config/rofi"

-- Bind helper
hl.bind(mod .. " + F1", hl.dsp.exec_cmd(script_dir .. "/bindhelper"))

-- Gamemode submap
local submap_id = "4321"
hl.bind("Control_R + p", function()
	hl.exec_cmd("notify-send -r " .. submap_id .. ' "Hyprland - submap" "gamemode"')
	hl.dispatch(hl.dsp.submap("gamemode"))
end)

hl.define_submap("gamemode", function()
	hl.bind("Control_R + p", function()
		hl.exec_cmd("notify-send -r " .. submap_id .. ' "Hyprland - submap" "reset"')
		hl.dispatch(hl.dsp.submap("reset"))
	end)

	-- Audio and brightness controls inside gamemode
	hl.bind(
		"XF86MonBrightnessUp",
		hl.dsp.exec_cmd(script_dir .. "/volume_brightness.sh brightness_up"),
		{ repeating = true, locked = true }
	)
	hl.bind(
		"XF86MonBrightnessDown",
		hl.dsp.exec_cmd(script_dir .. "/volume_brightness.sh brightness_down"),
		{ repeating = true, locked = true }
	)
	hl.bind(
		"XF86AudioRaiseVolume",
		hl.dsp.exec_cmd(script_dir .. "/volume_brightness.sh volume_up"),
		{ repeating = true, locked = true }
	)
	hl.bind(
		"XF86AudioLowerVolume",
		hl.dsp.exec_cmd(script_dir .. "/volume_brightness.sh volume_down"),
		{ repeating = true, locked = true }
	)
	hl.bind(
		"XF86AudioMute",
		hl.dsp.exec_cmd(script_dir .. "/volume_brightness.sh volume_mute"),
		{ repeating = true, locked = true }
	)
	hl.bind(
		"XF86AudioMicMute",
		hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
		{ repeating = true, locked = true }
	)

	hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
	hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
	hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
	hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })
end)

-- Native Lua screen magnification zoom (replaces the awk/hyprctl shell pipeline!)
hl.bind(mod .. " + " .. mod2 .. " + mouse_down", function()
	local z = hl.get_config("cursor.zoom_factor") or 1.0
	if z < 1.0 then
		z = 1.0
	end
	hl.config({ cursor = { zoom_factor = z * 1.25 } })
end)

hl.bind(mod .. " + " .. mod2 .. " + mouse_up", function()
	local z = hl.get_config("cursor.zoom_factor") or 1.0
	if z < 1.0 then
		z = 1.0
	end
	hl.config({ cursor = { zoom_factor = z / 1.25 } })
end)

-- Cursor with keyboard (ydotool)
local msens = 20
local cursor_moves = {
	{ "left", -msens, 0 },
	{ "down", 0, msens },
	{ "up", 0, -msens },
	{ "right", msens, 0 },
	{ "h", -msens, 0 },
	{ "j", 0, msens },
	{ "k", 0, -msens },
	{ "l", msens, 0 },
}
for _, m in ipairs(cursor_moves) do
	hl.bind(
		mod2 .. " + " .. m[1],
		hl.dsp.exec_cmd(string.format("ydotool mousemove -x%d -y%d", m[2], m[3])),
		{ repeating = true }
	)
end

hl.bind(mod2 .. " + y", hl.dsp.exec_cmd("ydotool click 0xC0"))
hl.bind(mod2 .. " + u", hl.dsp.exec_cmd("ydotool click 0xC2"))
hl.bind(mod2 .. " + i", hl.dsp.exec_cmd("ydotool click 0xC1"))

-- Applications
hl.bind(mod .. " + Return", hl.dsp.exec_cmd(terminal))
hl.bind(mod .. " + SHIFT + Return", hl.dsp.exec_cmd(terminal .. " -a foot-float"))
hl.bind(mod2 .. " + Return", hl.dsp.exec_cmd(terminal .. " tmux"))
hl.bind(mod .. " + w", hl.dsp.exec_cmd(browser))
hl.bind(mod .. " + SHIFT + w", hl.dsp.exec_cmd("~/linux-configs/bin/browserhist firefox rofi"))
hl.bind(mod .. " + CONTROL + w", hl.dsp.exec_cmd('~/.config/hypr/scripts/browseropen "firefox --search"'))
hl.bind(mod2 .. " + w", hl.dsp.exec_cmd("qutebrowser"))
hl.bind(mod2 .. " + SHIFT + w", hl.dsp.exec_cmd("~/linux-configs/bin/browserhist qutebrowser rofi"))
hl.bind(mod2 .. " + CONTROL + w", hl.dsp.exec_cmd('~/.config/hypr/scripts/browseropen "qutebrowser --target window"'))
hl.bind(mod .. " + m", hl.dsp.exec_cmd(script_dir .. "/menu-monitor"))
hl.bind(mod .. " + b", hl.dsp.exec_cmd(fileManager))
hl.bind(mod .. " + d", hl.dsp.exec_cmd("rofi -show combi -modes combi -config ~/.config/rofi/config-combi.rasi"))
hl.bind(mod .. " + SHIFT + d", hl.dsp.exec_cmd("rofi -show run -config ~/.config/rofi/config-run.rasi"))
hl.bind(mod .. " + F7", hl.dsp.exec_cmd("hyprpicker | wl-copy"))

-- Audio input / output
hl.bind(mod .. " + o", hl.dsp.exec_cmd(script_dir .. "/audio_changer.py"))

-- Dunst controls
hl.bind(mod .. " + n", hl.dsp.exec_cmd("dunstctl close"))
hl.bind(mod2 .. " + n", hl.dsp.exec_cmd("dunstctl action"))

-- Window selection & cycling
hl.bind(mod2 .. " + Tab", hl.dsp.exec_cmd(script_dir .. "/client-focus"))
-- hl.bind(mod .. " + Backspace", hl.dsp.custom("hyprexpo:expo", "toggle"))
hl.bind(mod .. " + Tab", hl.dsp.window.cycle_next())
hl.bind(mod .. " + SHIFT + Tab", hl.dsp.window.cycle_next({ prev = true, hist = true }))

-- Window & session actions
hl.bind(mod .. " + q", hl.dsp.window.close())
hl.bind(mod .. " + SHIFT + e", hl.dsp.exec_cmd("wlogout"))
hl.bind(mod .. " + SHIFT + r", hl.dsp.exec_cmd(script_dir .. "/reload"))
hl.bind(mod .. " + p", hl.dsp.layout("pseudo"))
-- hl.bind(mod .. " + e",      hl.dsp.layout("togglesplit"))
hl.bind(mod .. " + f", hl.dsp.window.fullscreen())
hl.bind(
	mod .. " + c",
	hl.dsp.exec_cmd(
		'cliphist list | rofi -dmenu -p "clipboard" -config '
			.. roficonf
			.. "/config-selector | cliphist decode | wl-copy"
	)
)
hl.bind(mod .. " + SHIFT + c", hl.dsp.exec_cmd('cliphist wipe && notify-send "Clipboard history cleared."'))

-- Screenshots
hl.bind("Print", hl.dsp.exec_cmd(script_dir .. "/screenshot region"))
hl.bind(mod .. " + Print", hl.dsp.exec_cmd(script_dir .. "/screenshot fullscreen"))

-- NOTE: doesn't work
local hy3 = hl.plugin and hl.plugin.hy3

local function bind_hy3(trigger, name, args)
	hl.bind(trigger, function()
		if hy3 and type(hy3[name]) == "function" then
			local dsp = hy3[name](args)
			if type(dsp) == "function" then
				dsp()
			elseif hl.dispatch then
				hl.dispatch(dsp)
			end
		else
			local cmd = args and ("hy3:" .. name .. " " .. args) or ("hy3:" .. name)
			os.execute("hyprctl dispatch '" .. cmd .. "' >/dev/null 2>&1 &")
		end
	end)
end

-- hy3 group & focus controls
bind_hy3(mod .. " + g", "makegroup", "opposite")
bind_hy3(mod .. " + SHIFT + g", "changegroup", "opposite")
bind_hy3(mod .. " + SHIFT + t", "changegroup", "toggletab")
bind_hy3(mod .. " + a", "changefocus", "raise")

-- Move focus with mod + arrow keys & hjkl (hy3)
local focus_dirs = {
	{ "left", "l" },
	{ "down", "d" },
	{ "up", "u" },
	{ "right", "r" },
	{ "h", "l" },
	{ "j", "d" },
	{ "k", "u" },
	{ "l", "r" },
}
for _, d in ipairs(focus_dirs) do
	bind_hy3(mod .. " + " .. d[1], "movefocus", d[2])
end

-- hl.bind(mod .. " + Space", hl.dsp.custom("hy3:togglefocuslayer"))
hl.bind(mod .. " + Space", hl.dsp.exec_cmd(script_dir .. "/menu-misc"))

-- Move window with mod + shift + arrow keys & hjkl (hy3)
for _, d in ipairs(focus_dirs) do
	hl.bind(
		mod .. " + SHIFT + " .. d[1],
		hl.dsp.exec_cmd(script_dir .. "/hy3-movewindow " .. d[2]),
		{ repeating = true }
	)
end

-- Resize window with mod2 + shift + arrow keys & hjkl
local resize_dirs = {
	{ "left", -10, 0 },
	{ "down", 0, 10 },
	{ "up", 0, -10 },
	{ "right", 10, 0 },
	{ "h", -10, 0 },
	{ "j", 0, 10 },
	{ "k", 0, -10 },
	{ "l", 10, 0 },
}
for _, r in ipairs(resize_dirs) do
	hl.bind(
		mod2 .. " + SHIFT + " .. r[1],
		hl.dsp.window.resize({ x = r[2], y = r[3], relative = true }),
		{ repeating = true }
	)
end

-- Workspaces 1-10 (mod + [0-9]) and 11-20 (mod2 + [0-9])
for i = 1, 10 do
	local key = tostring(i % 10)
	hl.bind(mod .. " + " .. key, hl.dsp.focus({ workspace = i }))
	hl.bind(mod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i, follow = false }))

	hl.bind(mod2 .. " + " .. key, hl.dsp.focus({ workspace = i + 10 }))
	hl.bind(mod2 .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i + 10, follow = false }))
end

-- Scroll through workspaces
hl.bind(mod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mouse dragging
hl.bind(mod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mod2 .. " + mouse:272", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys
hl.bind(
	"XF86AudioRaiseVolume",
	hl.dsp.exec_cmd(script_dir .. "/volume_brightness.sh volume_up"),
	{ repeating = true, locked = true }
)
hl.bind(
	"XF86AudioLowerVolume",
	hl.dsp.exec_cmd(script_dir .. "/volume_brightness.sh volume_down"),
	{ repeating = true, locked = true }
)
hl.bind(
	"XF86AudioMute",
	hl.dsp.exec_cmd(script_dir .. "/volume_brightness.sh volume_mute"),
	{ repeating = true, locked = true }
)
hl.bind(
	"XF86AudioMicMute",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
	{ repeating = true, locked = true }
)
hl.bind(
	"XF86MonBrightnessUp",
	hl.dsp.exec_cmd(script_dir .. "/volume_brightness.sh brightness_up"),
	{ repeating = true, locked = true }
)
hl.bind(
	"XF86MonBrightnessDown",
	hl.dsp.exec_cmd(script_dir .. "/volume_brightness.sh brightness_down"),
	{ repeating = true, locked = true }
)

-- Playerctl media keys
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })
