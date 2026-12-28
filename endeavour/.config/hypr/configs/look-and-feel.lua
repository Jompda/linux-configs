-- ~/.config/hypr/configs/look-and-feel.lua
local wm_dp1 = os.getenv("WM_DP1") or "DP-1"

hl.config({
	general = {
		gaps_in = 0, -- 4
		gaps_out = 0, -- 6
		border_size = 1, -- 2

		-- col.active_border = "rgba(33ccffee) rgba(00ff99ee) 45deg",
		["col.active_border"] = "rgba(fbf1c7ee)",
		["col.inactive_border"] = "rgba(595959aa)",

		resize_on_border = false,
		allow_tearing = false,
		layout = "hy3",
	},

	decoration = {
		rounding = 0, -- 6
		rounding_power = 2,

		active_opacity = 1.0,
		inactive_opacity = 0.9,
		-- fullscreen_opacity = 0.95,

		shadow = {
			enabled = true,
			range = 4,
			render_power = 3,
			color = "rgba(1a1a1aee)",
		},

		blur = {
			enabled = true,
			size = 3,
			passes = 1,
			vibrancy = 0.1696,
		},
	},
})

-- "Smart gaps" / "No gaps when only"
hl.workspace_rule({ workspace = "w[tv1]", gaps_out = 0, gaps_in = 0 })
hl.workspace_rule({ workspace = "f[1]", gaps_out = 0, gaps_in = 0 })

hl.window_rule({ match = { float = false, workspace = "w[tv1]" }, border_size = 0, rounding = 0 })
hl.window_rule({ match = { float = false, workspace = "f[1]" }, border_size = 0, rounding = 0 })

-- Opacity & float rules
-- hl.window_rule({ match = { class = "firefox|Chromium|org.qutebrowser.qutebrowser|foot|org.pwmt.zathura|mpv" }, opacity = { 1.0, 0.90 } })
hl.window_rule({ match = { title = "PCSX2" }, opacity = "1.0 0.90" })
hl.window_rule({ match = { class = "foot" }, opacity = "0.95 0.90" })
hl.window_rule({ match = { class = "Zotero" }, opacity = 1.0 })
hl.window_rule({ match = { class = "orage|foot-float" }, float = true })

-- Game rules
local regex_game_classes = "(^steam_app_\\d+$)|(gamescope)|(factorio)|(valheim\\.x86_64)|(cs2)"
hl.window_rule({
	match = { class = regex_game_classes },
	immediate = true,
	opacity = 1.0,
	fullscreen = true,
	monitor = wm_dp1,
	workspace = 10,
})

hl.window_rule({
	match = { class = "org.kde.yakuake" },
	float = true,
})
