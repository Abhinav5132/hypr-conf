-- ==================================================
--  KoolDots -> hypr-lua (2026)
--  License: GNU GPLv3 / SPDX: GPL-3.0-or-later
-- ==================================================
-- This is where you put your own keybinds. Check also
-- configs/Keybinds.lua to avoid conflicts. If you think the
-- pre-defined keybinds should be replaced (e.g. they clash with
-- global shortcuts), submit an issue / let me know in DC.
--
-- See https://wiki.hyprland.org/Configuring/Binds/ for more
-- See also UserConfigs/Laptops.lua for laptop keybinds.
--
-- IMPORTANT: To remap an existing keybind you MUST unbind it first.
-- Use hl.unbind(), e.g.:
--   hl.unbind("SUPER + RETURN")
--   hl.bind("SUPER + RETURN", hl.dsp.exec_cmd("ghostty"), { description = "Open terminal" })
-- ==================================================

hl.bind("SUPER + L", hl.dsp.exec_cmd("hyprlock"), { description = "Lock screen" })

-- For passthrough keyboard into a VM:
--   hl.bind("SUPER + ALT + P", hl.dsp.submap("passthru"), { description = "Passthrough" })
--   hl.submap({ name = "passthru", persist = true })
-- To unbind:
--   hl.bind("SUPER + ALT + P", hl.dsp.submap("reset"), { description = "Reset" })
--   hl.submap({ name = "reset", persist = true })