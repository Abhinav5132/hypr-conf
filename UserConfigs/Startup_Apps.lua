-- ==================================================
--  KoolDots -> hypr-lua (2026)
--  License: GNU GPLv3 / SPDX: GPL-3.0-or-later
-- ==================================================
-- User: commands/apps to run at launch.
-- Vendor defaults are in configs/Startup_Apps.lua
-- ==================================================

local G = require("_shared")
local scriptsDir = G.scriptsDir

hl.on("hyprland.start", function()
    -- Sync power profile to AC/battery state at login
    hl.exec_cmd(scriptsDir .. "/PowerProfilesAuto.sh")
end)