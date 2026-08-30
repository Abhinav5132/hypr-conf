local G = require("_shared")
local scriptsDir = G.scriptsDir

hl.on("hyprland.start", function()
    -- Sync power profile to AC/battery state at login
    hl.exec_cmd(scriptsDir .. "/PowerProfilesAuto.sh")
end)