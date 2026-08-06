-- ==================================================
--  KoolDots -> hypr-lua (2026)
--  Gateway/project: https://github.com/LinuxBeginnings
--  License: GNU GPLv3 / SPDX: GPL-3.0-or-later
--
-- Shared values (formerly hyprlang $variables).
-- Every module requiring this gets a copy of the shared state.
-- ==================================================

local G = {}

local home = os.getenv("HOME") or "/home/techy"

G.HOME          = home
G.configsDir    = home .. "/.config/hypr/configs"
G.UserConfigs   = home .. "/.config/hypr/UserConfigs"
G.scriptsDir    = home .. "/.config/hypr/scripts"
G.UserScripts   = home .. "/.config/hypr/UserScripts"

G.mainMod        = "SUPER"
G.Touchpad_Device = "asue1209:00-04f3:319f-touchpad"

-- User default apps  (formerly 01-UserDefaults.conf)
G.edit          = os.getenv("EDITOR") or "nano"
G.term          = "kitty"
G.files         = "thunar"
G.Search_Engine = "https://www.google.com/search?q={}"

-- Startup helpers
G.lock          = G.scriptsDir .. "/LockScreen.sh"
G.SwwwRandom    = G.UserScripts .. "/WallpaperAutoChange.sh"
G.livewallpaper = ""
G.wallDIR       = home .. "/Pictures/wallpapers"

return G