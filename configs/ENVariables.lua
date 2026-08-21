-- ==================================================
--  KoolDots -> hypr-lua (2026)
--  License: GNU GPLv3 / SPDX: GPL-3.0-or-later
--
-- Environment variables (defaults).
-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Environment-variables/
-- Set your default editor via ENV in UserConfigs/UserDefaults.lua
-- ==================================================

-- Current Version of KoolDots:
hl.env("DOTS_VERSION", "2.3.22")

--- Toolkit Backend Variables ---
hl.env("GDK_BACKEND", "wayland,x11,*")
hl.env("QT_QPA_PLATFORM", "wayland;xcb")
hl.env("CLUTTER_BACKEND", "wayland")

-- Run SDL2 applications on Wayland.
-- Remove or set to x11 if games that provide older SDL versions cause issues
hl.env("SDL_VIDEODRIVER", "wayland")

--- XDG Specifications ---
hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_TYPE", "wayland")

--- QT Variables ---
hl.env("QT_AUTO_SCREEN_SCALE_FACTOR", "1")
hl.env("QT_WAYLAND_DISABLE_WINDOWDECORATION", "1")
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")
hl.env("QT_STYLE_OVERRIDE", "kvantum")

--- hyprland-qt-support ---
hl.env("QT_QUICK_CONTROLS_STYLE", "org.hyprland.style")

--- xwayland apps scale fix (useful if you use monitor scaling) ---
-- Set same value if you use scaling in monitors.lua (1 = 100%, 1.5 = 150%)
-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/XWayland/
hl.env("GDK_SCALE", "1")
hl.env("QT_SCALE_FACTOR", "1")

-- Bibata-Modern-Ice-Cursor
-- NOTE: You must have the hyprcursor version to activate this.
hl.env("HYPRCURSOR_THEME", "Bibata-Modern-Ice")
hl.env("HYPRCURSOR_SIZE", "24")

--- firefox ---
hl.env("MOZ_ENABLE_WAYLAND", "1")

--- electron >28 apps (force native Wayland) ---
-- https://www.electronjs.org/docs/latest/api/environment-variables
hl.env("ELECTRON_OZONE_PLATFORM_HINT", "wayland")

--- java apps (run on native Wayland) ---
hl.env("JAVA_TOOL_OPTIONS", "-Dawt.toolkit.name=WLToolkit")

--- accessibility bridge off (no screen reader in use; saves at-spi processes) ---
hl.env("NO_AT_BRIDGE", "1")

--- NVIDIA ---
-- Only applied when the NVIDIA dGPU is actually active (module loaded).
-- With supergfxctl in "Integrated" mode the module is unloaded, so these are
-- skipped and VA-API/GLX auto-detect the AMD iGPU -> hardware video decode works.
-- When you switch to Hybrid/dGPU mode (requires re-login), Hyprland re-runs this
-- config and the NVIDIA variables are applied again.
local function file_exists(path)
    local f = io.open(path, "r")
    if f then f:close() return true end
    return false
end

if file_exists("/sys/module/nvidia/initstate") then
    -- From Hyprland Wiki; used when nvidia gpu is detected
    hl.env("LIBVA_DRIVER_NAME", "nvidia") -- libva-nvidia-driver bridge (NVDEC)
    hl.env("__GLX_VENDOR_LIBRARY_NAME", "nvidia")
    hl.env("NVD_BACKEND", "direct")
    hl.env("GSK_RENDERER", "ngl")
end

--- additional ENVs for nvidia. Caution, activate with care ---
-- hl.env("GBM_BACKEND", "nvidia-drm")
-- hl.env("__GL_GSYNC_ALLOWED", "1") -- adaptive Vsync
-- hl.env("__NV_PRIME_RENDER_OFFLOAD", "1")
-- hl.env("__VK_LAYER_NV_optimus", "NVIDIA_only")
-- hl.env("WLR_DRM_NO_ATOMIC", "1")

--- FOR VM and POSSIBLY NVIDIA ---
-- hl.env("LIBGL_ALWAYS_SOFTWARE", "1") -- Warning: may crash hyprland
-- hl.env("WLR_RENDERER_ALLOW_SOFTWARE", "1")

--- nvidia firefox ---
-- https://github.com/elFarto/nvidia-vaapi-driver#configuration
-- hl.env("MOZ_DISABLE_RDD_SANDBOX", "1")
-- hl.env("EGL_PLATFORM", "wayland")

--- Aquamarine Environment Variables (Hyprland > 0.45) ---
-- https://wiki.hypr.land/Configuring/Advanced-and-Cool/Environment-variables/
-- hl.env("AQ_TRACE", "1")
-- hl.env("AQ_DRM_DEVICES", "/dev/dri/card1:/dev/dri/card0")
-- hl.env("AQ_MGPU_NO_EXPLICIT", "1")
-- hl.env("AQ_NO_MODIFIERS", "1")

--- Hyprland Environment Variables ---
-- hl.env("HYPRLAND_TRACE", "1")
-- hl.env("HYPRLAND_NO_RT", "1")
-- hl.env("HYPRLAND_NO_SD_NOTIFY", "1")
-- hl.env("HYPRLAND_NO_SD_VARS", "1")
