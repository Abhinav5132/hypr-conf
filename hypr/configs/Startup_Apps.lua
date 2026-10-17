local G = require("_shared")
local scriptsDir = G.scriptsDir

hl.on("hyprland.start", function()
	-- Wallpaper daemon
	hl.exec_cmd(scriptsDir .. "/WallpaperDaemon.sh")

	-- Startup / session wiring
	hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
	hl.exec_cmd("systemctl --user import-environment WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
	hl.exec_cmd(scriptsDir .. '/Dropterminal.sh "kitty --class kitty-dropterm"')
	hl.exec_cmd(scriptsDir .. "/Polkit.sh")
	hl.exec_cmd("nm-applet --indicator")
	hl.exec_cmd("mako")
	hl.exec_cmd("blueman-applet")
	hl.exec_cmd(scriptsDir .. "/PortalHyprland.sh")
	hl.exec_cmd("waybar")
	-- hl.exec_cmd("hypridle")
	--keyring
	hl.exec_cmd("/usr/bin/gnome-keyring-daemon --start --components=secrets")

	-- Clipboard manager
	hl.exec_cmd("wl-paste --type text --watch cliphist store")
end)
