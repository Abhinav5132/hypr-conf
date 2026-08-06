-- ==================================================
--  KoolDots -> hypr-lua (2026)
--  License: GNU GPLv3 / SPDX: GPL-3.0-or-later
-- ==================================================
-- User Environment variables. See:
--   https://wiki.hyprland.org/Configuring/Environment-variables/
-- Set your default editor through ENV in UserConfigs/UserDefaults.lua
--
-- NOTE: vendor defaults live in configs/ENVariables.lua
-- ==================================================

-- ### QT Variables ###
-- hl.env("QT_AUTO_SCREEN_SCALE_FACTOR", "1")
-- hl.env("QT_WAYLAND_DISABLE_WINDOWDECORATION", "1")
-- hl.env("QT_QPA_PLATFORMTHEME", "qt5ct")
-- hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")

-- ### xwayland apps scale fix (monitor scaling) ###
-- 1 is 100% 1.5 is 150%
-- hl.env("GDK_SCALE", "1")
-- hl.env("QT_SCALE_FACTOR", "1")

-- ### NVIDIA ###
-- hl.env("LIBVA_DRIVER_NAME", "nvidia")
-- hl.env("__GLX_VENDOR_LIBRARY_NAME", "nvidia")
-- hl.env("NVD_BACKEND", "direct")
-- hl.env("GSK_RENDERER", "ngl")