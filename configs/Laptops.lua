-- ==================================================
--  KoolDots -> hypr-lua (2026)
--  License: GNU GPLv3 / SPDX: GPL-3.0-or-later
--
-- Laptop-related configs and keybinds (addendum to Keybinds.lua).
-- See https://wiki.hypr.land/Configuring/Basics/Variables/ for variable settings.
-- ==================================================

local G = require("_shared")
local mainMod = G.mainMod
local scriptsDir = G.scriptsDir

-- For disabling touchpad: `hyprctl devices` for the device name.
local Touchpad_Device = G.Touchpad_Device

-- Keyboard / monitor brightness + ASUS laptop buttons
hl.bind("XF86KbdBrightnessDown", hl.dsp.exec_cmd(scriptsDir .. "/BrightnessKbd.sh --dec"), { repeating = true, description = "decrease keyboard brightness" })
hl.bind("XF86KbdBrightnessUp", hl.dsp.exec_cmd(scriptsDir .. "/BrightnessKbd.sh --inc"), { repeating = true, description = "increase keyboard brightness" })
hl.bind("XF86Launch1", hl.dsp.exec_cmd("rog-control-center"), { description = "ASUS Armory crate button" })
hl.bind("XF86Launch3", hl.dsp.exec_cmd("asusctl led-mode -n"), { description = "FN+F4 switch keyboard RGB profile" })
hl.bind("XF86Launch4", hl.dsp.exec_cmd("asusctl profile -n"), { description = "FN+F5 change fan profiles (Quiet, Balance, Performance)" })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd(scriptsDir .. "/Brightness.sh --dec"), { repeating = true, description = "decrease monitor brightness" })
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd(scriptsDir .. "/Brightness.sh --inc"), { repeating = true, description = "increase monitor brightness" })
hl.bind("XF86TouchpadToggle", hl.dsp.exec_cmd(scriptsDir .. "/TouchPad.sh"), { description = "disable touchpad" })

-- Screenshot keybindings using F6 (no PrintScr button)
hl.bind(mainMod .. " + F6", hl.dsp.exec_cmd(scriptsDir .. "/ScreenShot.sh --now"), { description = "screenshot" })
hl.bind(mainMod .. " + SHIFT + F6", hl.dsp.exec_cmd(scriptsDir .. "/ScreenShot.sh --area"), { description = "screenshot (area)" })
hl.bind(mainMod .. " + CTRL + F6", hl.dsp.exec_cmd(scriptsDir .. "/ScreenShot.sh --in5"), { description = "screenshot (5 secs delay)" })
hl.bind(mainMod .. " + ALT + F6", hl.dsp.exec_cmd(scriptsDir .. "/ScreenShot.sh --in10"), { description = "screenshot (10 secs delay)" })
hl.bind("ALT + F6", hl.dsp.exec_cmd(scriptsDir .. "/ScreenShot.sh --active"), { description = "screenshot (active window only)" })

-- Touchpad device config
local TOUCHPAD_ENABLED = true
hl.device({
    name    = Touchpad_Device,
    enabled = TOUCHPAD_ENABLED,
})