-- ==================================================
--  KoolDots -> hypr-lua (2026)
--  Gateway/project: https://github.com/LinuxBeginnings
--  License: GNU GPLv3 / SPDX: GPL-3.0-or-later
--
-- Hyprland Lua config entry point.
-- Loaded INSTEAD of hyprland.conf when Hyprland >= 0.55 sees
-- ~/.config/hypr/hyprland.lua
--
-- Order matters: defaults first, then user additions/overrides,
-- matching the old source= chain in hyprland.conf.
-- ==================================================

local G = require("_shared")

-- Initial boot script (runs once; guarded by ~/.config/hypr/.initial_startup_done)
hl.on("hyprland.start", function()
    hl.exec_cmd(G.HOME .. "/.config/hypr/initial-boot.sh")
end)

-- ENVIRONMENT VARIABLES (defaults then user)
require("configs.ENVariables")
require("UserConfigs.ENVariables")

-- KEYBINDS (defaults; includes 01-UserDefaults for $term/$files)
require("configs.Keybinds")

-- STARTUP APPS (defaults then user)
require("configs.Startup_Apps")
require("UserConfigs.Startup_Apps")

-- LAPTOP RELATED (defaults then user)
require("configs.Laptops")
require("UserConfigs.Laptops")
require("UserConfigs.LaptopDisplay")

-- WINDOW RULES & LAYER RULES (defaults then user)
require("configs.WindowRules")
require("UserConfigs.WindowRules")

-- MAIN SETTINGS (defaults)
require("configs.SystemSettings")

-- USER DECORATIONS / ANIMATIONS / KEYBINDS / SETTINGS / DEFAULTS
require("UserConfigs.UserDecorations")
require("UserConfigs.UserAnimations")
require("UserConfigs.UserKeybinds")
require("UserConfigs.UserSettings")
require("UserConfigs.UserDefaults")

-- MONITORS (nwg-displays writes this file; also present as monitors.conf fallback)
require("monitors")

-- Dynamic reload convenience: reload from hyprctl stays a plain `hyprctl reload`
