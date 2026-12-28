-- ~/.config/hypr/configs/autostart.lua
local script_dir = _G.vars.script_dir

hl.on("hyprland.start", function()
	-- hl.exec_cmd("nm-applet") -- somehow gets started automatically
	hl.exec_cmd("hypridle")
	hl.exec_cmd("waybar")
	hl.exec_cmd("hyprpaper")
	hl.exec_cmd("dunst -conf ~/.config/dunst/dunstrc-wayland")
	hl.exec_cmd("wl-paste --watch cliphist store")
	hl.exec_cmd('udiskie -an --file-manager "foot ranger"')
	hl.exec_cmd("powerprofilesctl set performance")
	hl.exec_cmd("pidof -x low-battery || " .. script_dir .. "/battery-low")
	hl.exec_cmd("systemctl --user start hyprpolkitagent")
	hl.exec_cmd("xhost +SI:localuser:root")
end)

