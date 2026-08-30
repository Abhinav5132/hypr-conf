local G = require("_shared")

-- Initial boot script (runs once; guarded by ~/.config/hypr/.initial_startup_done)
hl.on("hyprland.start", function()
	hl.exec_cmd(G.HOME .. "/.config/hypr/initial-boot.sh")
end)

-- ENVIRONMENT VARIABLES (defaults then user)
require("configs.ENVariables")

-- KEYBINDS (defaults; includes 01-UserDefaults for $term/$files)
require("configs.Keybinds")

-- STARTUP APPS (defaults then user)
require("configs.Startup_Apps")
require("UserConfigs.Startup_Apps")
-- MAIN SETTINGS (defaults)
require("configs.SystemSettings")

-- USER DECORATIONS / ANIMATIONS / KEYBINDS / SETTINGS / DEFAULTS
require("UserConfigs.UserDecorations")
require("UserConfigs.UserAnimations")
require("UserConfigs.UserKeybinds")
require("UserConfigs.UserDefaults")

-- MONITORS (nwg-displays writes this file; also present as monitors.conf fallback)
require("monitors")
