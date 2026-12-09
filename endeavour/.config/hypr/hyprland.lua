-- ~/.config/hypr/hyprland.lua
-- Refer to https://wiki.hypr.land/configuring/ for more information

-- Start plugins
hl.on("hyprland.start", function()
	hl.exec_cmd("hyprpm reload -n")
end)

-- Shared environment / variables (accessible across required modules via _G)
_G.vars = {
	script_dir = os.getenv("HOME") .. "/.config/hypr/scripts",
	terminal = "foot", -- "xfce4-terminal"
	browser = "firefox",
	fileManager = "thunar",
	mod = os.getenv("WM_MOD") or "SUPER",
	mod2 = os.getenv("WM_MOD2") or "ALT",
}

-- Load modular configs (each require runs in a protected scope)
require("configs.autostart")
--require("configs.keybinds")
require("configs.keybinds_pluginless")
--require("configs.plugins")
require("configs.animations")
require("configs.look-and-feel")
require("configs.monitors-windows-and-workspaces")

-- Environment variables (uncomment if needed)
-- os.setenv("XCURSOR_SIZE", "24")
-- os.setenv("HYPRCURSOR_SIZE", "24")

-- Core settings
local mouse_sens = tonumber(os.getenv("MOUSE_SENS")) or 0

hl.config({
	dwindle = {
		preserve_split = true,
	},

	master = {
		new_status = "slave",
		-- orientation = "left",
		-- allow_small_split = true,
	},

	misc = {
		force_default_wallpaper = 0,
		disable_hyprland_logo = true,
	},

	cursor = {
		inactive_timeout = 3,
	},

	input = {
		kb_layout = "fi",
		kb_variant = "",
		kb_model = "",
		kb_options = "",
		kb_rules = "",

		repeat_delay = 300,
		repeat_rate = 50,

		follow_mouse = 1,
		sensitivity = mouse_sens,

		touchpad = {
			natural_scroll = true,
		},
	},

	-- gestures = {
	--     workspace_swipe = false,
	-- },
})

-- Per-device config
hl.device({
	name = "epic-mouse-v1",
	sensitivity = -0.5,
})

-- Example window rules
-- hl.window_rule({ match = { class = "^(kitty)$", title = "^(kitty)$" }, float = true })
-- hl.window_rule({ match = { class = "*" }, suppress_event = "maximize" })
-- hl.window_rule({ match = { class = "^$", title = "^$", xwayland = true, float = true, fullscreen = false, pinned = false }, no_focus = true })
