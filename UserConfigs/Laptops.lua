-- ==================================================
--  KoolDots -> hypr-lua (2026)
--  License: GNU GPLv3 / SPDX: GPL-3.0-or-later
-- ==================================================
-- User laptop keybinds / lid-switch behavior.
-- Addendum to configs/Keybinds.lua
--
-- Use hl.bind_twice (bindl) and hl.switch for lid-switch handling.
-- See: https://wiki.hyprland.org/Configuring/Binds/#switches
-- ==================================================

local G = require("_shared")

-- Below are useful when connecting your laptop to an external display.
-- Uncomment to disable the laptop monitor when the lid is closed.

-- hl.bind_twice({ description = "Lid open -> enable eDP-1", action = function()
--     hl.exec_cmd("hyprctl keyword monitor eDP-1, preferred, auto, 1")
-- end })
-- hl.bind_twice({ description = "Lid closed -> disable eDP-1", action = function()
--     hl.exec_cmd("hyprctl keyword monitor eDP-1, disable")
-- end })

-- Alternative: write the eDP-1 rule into UserConfigs/LaptopDisplay.lua on lid toggle.
-- hl.bind_twice({ description = "Lid open -> reset LaptopDisplay.lua", action = function()
--     hl.exec_cmd([[echo "hl.monitor({ output = 'eDP-1', mode = 'preferred', position = 'auto', scale = 1 })" > ]] .. G.UserConfigs .. "/LaptopDisplay.lua")
-- end })