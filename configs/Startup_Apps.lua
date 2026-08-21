-- ==================================================
--  KoolDots -> hypr-lua (2026)
--  License: GNU GPLv3 / SPDX: GPL-3.0-or-later
--
-- Applications executed at launch (vendor defaults).
-- exec-once is replaced by the hyprland.start event.
-- ==================================================

local G = require("_shared")
local scriptsDir = G.scriptsDir
local UserScripts = G.UserScripts

hl.on("hyprland.start", function()

    -- Wallpaper daemon
    hl.exec_cmd(scriptsDir .. "/WallpaperDaemon.sh")

    -- Startup / session wiring
    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
    hl.exec_cmd("systemctl --user import-environment WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
    hl.exec_cmd(scriptsDir .. "/Dropterminal.sh \"kitty --class kitty-dropterm\"")
    hl.exec_cmd(scriptsDir .. "/Polkit.sh")
    hl.exec_cmd("nm-applet --indicator")
    hl.exec_cmd("mako") -- lightweight notification daemon (replaced swaync)
    hl.exec_cmd("blueman-applet")
    -- hl.exec_cmd("rog-control-center") -- perf: start on demand instead
    hl.exec_cmd(scriptsDir .. "/PortalHyprland.sh")
    hl.exec_cmd("waybar")
    -- hl.exec_cmd("qs -c overview") -- perf: Quickshell Overview disabled
    hl.exec_cmd("hypridle")

    -- Clipboard manager (text only; image history watcher removed for perf)
    hl.exec_cmd("wl-paste --type text --watch cliphist store")

    -- Initialize layout-aware J/K keybinds (was exec-once in Startup_Apps.conf)
    hl.exec_cmd(scriptsDir .. "/KeybindsLayoutInit.sh")
end)

-- Rainbow borders (disabled by default; use the quick settings menu)
-- hl.on("hyprland.start", function() hl.exec_cmd(UserScripts .. "/RainbowBorders.sh") end)