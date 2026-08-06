-- ==================================================
--  KoolDots -> hypr-lua (2026)
--  License: GNU GPLv3 / SPDX: GPL-3.0-or-later
--
-- Vendor defaults for window rules and layer rules.
-- See https://wiki.hypr.land/Configuring/Basics/Window-Rules/
--
-- Rules are evaluated top to bottom, so order matters!
-- ==================================================

--- TAGS ---------------------------------------------------------
-- Browser tags
hl.window_rule({ match = { class = "^([Ff]irefox|org.mozilla.firefox|[Ff]irefox-esr|[Ff]irefox-bin)$" }, tag = "+browser" })
hl.window_rule({ match = { class = "^([Gg]oogle-chrome(-beta|-dev|-unstable)?)$" }, tag = "+browser" })
hl.window_rule({ match = { class = "^(chrome-.+-Default)$" }, tag = "+browser" })
hl.window_rule({ match = { class = "^([Cc]hromium)$" }, tag = "+browser" })
hl.window_rule({ match = { class = "^([Mm]icrosoft-edge(-stable|-beta|-dev|-unstable))$" }, tag = "+browser" })
hl.window_rule({ match = { class = "^([Bb]rave-browser(-beta|-dev|-unstable)?)$" }, tag = "+browser" })
hl.window_rule({ match = { class = "^([Tt]horium-browser|[Cc]achy-browser)$" }, tag = "+browser" })
hl.window_rule({ match = { class = "^(zen-alpha|zen)$" }, tag = "+browser" })

-- Notif tags
hl.window_rule({ match = { class = "^(swaync-control-center|swaync-notification-window|swaync-client|class)$" }, tag = "+notif" })

-- KooL settings tags
hl.window_rule({ match = { title = "^(KooL Quick Cheat Sheet)$" }, tag = "+KooL_Cheat" })
hl.window_rule({ match = { title = "^(KooL Hyprland Settings)$" }, tag = "+KooL_Settings" })
hl.window_rule({ match = { class = "^(nwg-displays|nwg-look)$" }, tag = "+KooL-Settings" })

-- Terminal tags
hl.window_rule({ match = { class = "^(ghostty|wezterm|Alacritty|kitty|kitty-dropterm)$" }, tag = "+terminal" })

-- Email tags
hl.window_rule({ match = { class = "^([Tt]hunderbird|org.mozilla.Thunderbird)$" }, tag = "+email" })
hl.window_rule({ match = { class = "^(eu.betterbird.Betterbird)$" }, tag = "+email" })
hl.window_rule({ match = { class = "^(org.gnome.Evolution)$" }, tag = "+email" })

-- Project tags
hl.window_rule({ match = { class = "^(codium|codium-url-handler|VSCodium)$" }, tag = "+projects" })
hl.window_rule({ match = { class = "^(VSCode|code|code-url-handler)$" }, tag = "+projects" })
hl.window_rule({ match = { class = "^(jetbrains-.+)$" }, tag = "+projects" })
hl.window_rule({ match = { class = "^(dev.zed.Zed|antigravity)$" }, tag = "+projects" })

-- Screenshare tags
hl.window_rule({ match = { class = "^(com.obsproject.Studio)$" }, tag = "+screenshare" })

-- IM tags
hl.window_rule({ match = { class = "^([Dd]iscord|[Ww]ebCord|[Vv]esktop)$" }, tag = "+im" })
hl.window_rule({ match = { class = "^([Ff]erdium)$" }, tag = "+im" })
hl.window_rule({ match = { class = "^([Ww]hatsapp-for-linux|ZapZap|com.rtosta.zapzap)$" }, tag = "+im" })
hl.window_rule({ match = { class = "^(org.telegram.desktop|io.github.tdesktop_x64.TDesktop)$" }, tag = "+im" })
hl.window_rule({ match = { class = "^(teams-for-linux)$" }, tag = "+im" })
hl.window_rule({ match = { class = "^(im.riot.Riot|Element)$" }, tag = "+im" })

-- Game tags
hl.window_rule({ match = { class = "^(gamescope)$" }, tag = "+games" })
hl.window_rule({ match = { class = "^(steam_app_\\d+)$" }, tag = "+games" })
hl.window_rule({ match = { xdg_tag = "^(proton-game)$" }, tag = "+games" })

-- Gamestore tags
hl.window_rule({ match = { class = "^([Ss]team)$" }, tag = "+gamestore" })
hl.window_rule({ match = { title = "^([Ll]utris)$" }, tag = "+gamestore" })
hl.window_rule({ match = { class = "^(com.heroicgameslauncher.hgl)$" }, tag = "+gamestore" })

-- File-manager tags
hl.window_rule({ match = { class = "^([Tt]hunar|org.gnome.Nautilus|[Pp]cmanfm-qt)$" }, tag = "+file-manager" })
hl.window_rule({ match = { class = "^(app.drey.Warp)$" }, tag = "+file-manager" })

-- Wallpaper tags
hl.window_rule({ match = { class = "^([Ww]aytrogen)$" }, tag = "+wallpaper" })

-- Multimedia tags
hl.window_rule({ match = { class = "^([Aa]udacious)$" }, tag = "+multimedia" })

-- Multimedia-video tags
hl.window_rule({ match = { class = "^([Mm]pv|vlc)$" }, tag = "+multimedia_video" })

-- Settings tags
hl.window_rule({ match = { title = "^(ROG Control)$" }, tag = "+settings" })
hl.window_rule({ match = { class = "^(wihotspot(-gui)?)$" }, tag = "+settings" })
hl.window_rule({ match = { class = "^([Bb]aobab|org.gnome.[Bb]aobab)$" }, tag = "+settings" })
hl.window_rule({ match = { class = "^(gnome-disks|wihotspot(-gui)?)$" }, tag = "+settings" })
hl.window_rule({ match = { title = "Kvantum Manager" }, tag = "+settings" })
hl.window_rule({ match = { class = "^(file-roller|org.gnome.FileRoller)$" }, tag = "+settings" })
hl.window_rule({ match = { class = "^(nm-applet|nm-connection-editor|blueman-manager)$" }, tag = "+settings" })
hl.window_rule({ match = { class = "^(pavucontrol|org.pulseaudio.pavucontrol|com.saivert.pwvucontrol)$" }, tag = "+settings" })
hl.window_rule({ match = { class = "^(qt5ct|qt6ct)$" }, tag = "+settings" })
hl.window_rule({ match = { class = "xdg-desktop-portal-gtk" }, tag = "+settings" })
hl.window_rule({ match = { class = "^(org.kde.polkit-kde-authentication-agent-1)$" }, tag = "+settings" })
hl.window_rule({ match = { class = "^([Rr]ofi)$" }, tag = "+settings" })
hl.window_rule({ match = { class = "^(btrfs-assistant)$" }, tag = "+settings" })
hl.window_rule({ match = { class = "^(timeshift-gtk)$" }, tag = "+settings" })

-- Viewer tags
hl.window_rule({ match = { class = "^(gnome-system-monitor|org.gnome.SystemMonitor|io.missioncenter.MissionCenter)$" }, tag = "+viewer" })
hl.window_rule({ match = { class = "^(evince)$" }, tag = "+viewer" })
hl.window_rule({ match = { class = "^(eog|org.gnome.Loupe)$" }, tag = "+viewer" })

--- SPECIAL OVERRIDE RULES ----------------------------------------

hl.window_rule({ match = { tag = "multimedia" }, no_blur = true })
hl.window_rule({ match = { tag = "multimedia" }, opacity = "1.0" })

--- FLOAT ---------------------------------------------------------

hl.window_rule({ match = { class = "([Zz]oom|onedriver|onedriver-launcher)" }, float = true })
hl.window_rule({ match = { class = "^(mpv|com.github.rafostar.Clapper)$" }, float = true })
hl.window_rule({ match = { class = "^([Qq]alculate-gtk)$" }, float = true })

-- Float popups and dialogs
hl.window_rule({ match = { title = "^(Authentication Required)$" }, float = true, center = true })
hl.window_rule({
    match = {
        class = "^(xfce-polkit|mate-polkit|polkit-mate-authentication-agent-1)$",
        title = "^(Authentication required|Authentication Required)$",
    },
    float  = true,
    center = true,
    size   = { "monitor_w*0.35", "monitor_h*0.35" },
})
hl.window_rule({ match = { class = "(codium|codium-url-handler|VSCodium)", title = "negative:(.*codium.*|.*VSCodium.*)" }, float = true })
hl.window_rule({ match = { class = "^(com.heroicgameslauncher.hgl)$", title = "negative:(Heroic Games Launcher)" }, float = true })
hl.window_rule({ match = { class = "^([Ss]team)$", title = "negative:^([Ss]team)$" }, float = true })
hl.window_rule({ match = { title = "^(Add Folder to Workspace)$" }, float = true, size = { "monitor_w*0.7", "monitor_h*0.6" }, center = true })
hl.window_rule({ match = { title = "^(Save As)$" }, float = true, size = { "monitor_w*0.7", "monitor_h*0.6" }, center = true })
hl.window_rule({ match = { initial_title = "Open Files" }, float = true, size = { "monitor_w*0.7", "monitor_h*0.6" } })
hl.window_rule({ match = { title = "^(SDDM Background)$" }, float = true, center = true, size = { "monitor_w*0.16", "monitor_h*0.12" } })
hl.window_rule({ match = { class = "^(yad)$" }, float = true, center = true, size = { "monitor_w*0.2", "monitor_h*0.2" } })
hl.window_rule({ match = { class = "^(hyprland-donate-screen)$" }, float = true, center = true })

--- POSITION --------------------------------------------------------

hl.window_rule({ match = { title = "^(ROG Control)$" }, center = true })
hl.window_rule({ match = { title = "^(Keybindings)$" }, center = true })
hl.window_rule({ match = { class = "^(pavucontrol|org.pulseaudio.pavucontrol|com.saivert.pwvucontrol)$" }, center = true })
hl.window_rule({ match = { class = "^([Ww]hatsapp-for-linux|ZapZap|com.rtosta.zapzap)$" }, center = true })
hl.window_rule({ match = { class = "^(nm-connection-editor)$" }, center = true })
hl.window_rule({ match = { class = "^(nm-applet)$", title = "^(Wi-Fi Network Authentication Required)$" }, center = true })

--- IDLE INHIBIT ----------------------------------------------------

hl.window_rule({ match = { fullscreen = true }, idle_inhibit = "fullscreen" })
hl.window_rule({ match = { fullscreen = true }, idle_inhibit = "fullscreen" })
hl.window_rule({ match = { class = ".*" }, idle_inhibit = "fullscreen" })
hl.window_rule({ match = { title = ".*" }, idle_inhibit = "fullscreen" })

--- OPACITY ----------------------------------------------------------

hl.window_rule({ match = { tag = "browser" }, opacity = "1.0 1.0" })
hl.window_rule({ match = { tag = "projects" }, opacity = "1.0 1.0" })
hl.window_rule({ match = { tag = "im" }, opacity = "1.0 1.0" })
hl.window_rule({ match = { tag = "multimedia" }, opacity = "1.0 1.0" })
hl.window_rule({ match = { tag = "file-manager" }, opacity = "1.0 1.0" })
hl.window_rule({ match = { tag = "terminal" }, opacity = "1.0 1.0" })
hl.window_rule({ match = { class = "^(gedit|org.gnome.TextEditor|mousepad)$" }, opacity = "1.0 1.0" })
hl.window_rule({ match = { class = "^(deluge)$" }, opacity = "1.0 1.0" })
hl.window_rule({ match = { class = "^(seahorse)$" }, opacity = "1.0 1.0" })

--- NO INITIAL FOCUS --------------------------------------------------

-- IntelliJ Products: don't take focus to windows that appear on hover
hl.window_rule({ match = { class = "^(jetbrains-.*)$" }, no_initial_focus = true })
hl.window_rule({ match = { title = "^(wind.*)$" }, no_initial_focus = true })

--- LAYER RULES -------------------------------------------------------

hl.layer_rule({ match = { namespace = "rofi" }, blur = true })
hl.layer_rule({ match = { namespace = "notifications" }, blur = true })
hl.layer_rule({ match = { namespace = "quickshell:overview" }, blur = true })
hl.layer_rule({ match = { namespace = "quickshell:overview" }, ignore_alpha = 0.5 })

hl.layer_rule({ match = { namespace = "wallpaper" }, blur = true })
hl.layer_rule({ match = { namespace = "rofi" }, animation = "slide" })
hl.layer_rule({ match = { namespace = "notifications" }, animation = "slide" })

-- Optional: resolve blurred corners in rofi (add to User Window Rules)
-- hl.layer_rule({ match = { namespace = "rofi" }, blur = true, ignore_alpha = 0 })
-- hl.layer_rule({ match = { namespace = "waybar" }, blur = true })

--- NAMED RULES ---------------------------------------------------------

hl.window_rule({
    name             = "Picture-in-Picture",
    match            = { title = "^[Pp]icture-in-[Pp]icture$" },
    float            = true,
    move             = { "72%", "7%" },
    opacity          = "0.95 0.75",
    pin              = true,
    keep_aspect_ratio = true,
    size             = { "monitor_w*0.3", "monitor_h*0.3" },
})

-- Named rule for CachyOS Kernel Manager
hl.window_rule({
    name  = "CachyOS Kernel Manager",
    match = {
        class         = "^(org.cachyos.KernelManager)$",
        title         = "^(CachyOS Kernel Manager)$",
        initial_class = "^(org.cachyos.KernelManager)$",
        initial_title = "^(CachyOS Kernel Manager)$",
    },
    float  = true,
    center = true,
    size   = { "monitor_w*0.6", "monitor_h*0.6" },
})

-- Named rule for Mainline Kernels
hl.window_rule({
    name  = "Mainline Kernels",
    match = {
        class         = "^(mainline-gtk)$",
        title         = "^(Mainline Kernels)$",
        initial_class = "^(mainline-gtk)$",
        initial_title = "^(Mainline Kernels)$",
    },
    float  = true,
    center = true,
    size   = { "monitor_w*0.45", "monitor_h*0.55" },
})

-- Named rule for Kwallet
hl.window_rule({
    name  = "Kwallet",
    match = {
        class         = "^(org.kde.kwalletmanager)$",
        title         = "^(Wallet Manager)$",
        initial_class = "^(org.kde.kwalletmanager)$",
        initial_title = "^(Wallet Manager)$",
    },
    float  = true,
    center = true,
    size   = { "monitor_w*0.6", "monitor_h*0.6" },
})

-- Named rule for NVIDIA Settings
hl.window_rule({
    name  = "NVIDIA Settings",
    match = {
        class         = "^(nvidia-settings)$",
        title         = "^(NVIDIA Settings)$",
        initial_class = "^(nvidia-settings)$",
        initial_title = "^(NVIDIA Settings)$",
    },
    float  = true,
    center = true,
    size   = { "monitor_w*0.6", "monitor_h*0.6" },
})

-- Named rule for CachyOS Package Installer
hl.window_rule({
    name  = "CachyOS Package Installer",
    match = {
        class         = "^(org.cachyos.cachyos-pi)$",
        title         = "^(CachyOS Package Installer)$",
        initial_class = "^(org.cachyos.cachyos-pi)$",
        initial_title = "^(CachyOS Package Installer)$",
    },
    float  = true,
    center = true,
    size   = { "monitor_w*0.6", "monitor_h*0.6" },
})

-- Named rule for CachyOS Hello
hl.window_rule({
    name  = "CachyOS Hello",
    match = {
        class         = "^(CachyOSHello)$",
        title         = "^(CachyOS Hello)$",
        initial_class = "^(CachyOSHello)$",
        initial_title = "^(CachyOS Hello)$",
    },
    float  = true,
    center = true,
    size   = { "monitor_w*0.6", "monitor_h*0.6" },
})

-- Named rule for Cache Cleaner - Octopi
hl.window_rule({
    name  = "Cache Cleaner - Octopi",
    match = {
        class         = "^(octopi-cachecleaner)$",
        title         = "^(Cache Cleaner - Octopi)$",
        initial_class = "^(octopi-cachecleaner)$",
        initial_title = "^(Cache Cleaner - Octopi)$",
    },
    float  = true,
    center = true,
    size   = { "monitor_w*0.6", "monitor_h*0.6" },
})

-- Named rule for Octopi Package Manager
hl.window_rule({
    name  = "Octopi Package Manager",
    match = {
        class         = "^(octopi)$",
        title         = "^(Octopi)$",
        initial_class = "^(octopi)$",
        initial_title = "^(Octopi)$",
    },
    float  = true,
    center = true,
    size   = { "monitor_w*0.6", "monitor_h*0.6" },
})

-- Named rule for Repository Editor - Octopi
hl.window_rule({
    name  = "Repository Editor - Octopi",
    match = {
        class         = "^(octopi-repoeditor)$",
        title         = "^(Repository Editor - Octopi)$",
        initial_class = "^(octopi-repoeditor)$",
        initial_title = "^(Repository Editor - Octop)$",
    },
    float  = true,
    center = true,
    size   = { "monitor_w*0.6", "monitor_h*0.6" },
})

-- Named rule for KooL Cheat (tag)
hl.window_rule({
    name   = "KooL Cheat (tag)",
    match  = { tag = "KooL_Cheat" },
    float  = true,
    center = true,
    size   = { "monitor_w*0.65", "monitor_h*0.9" },
})

-- Named rule for Wallpaper (tag)
hl.window_rule({
    name    = "Wallpaper (tag)",
    match   = { tag = "wallpaper" },
    float   = true,
    center  = true,
    size    = { "monitor_w*0.7", "monitor_h*0.7" },
    opacity = "0.9 0.7",
})

-- Named rule for Settings (tag)
hl.window_rule({
    name    = "Settings (tag)",
    match   = { tag = "settings" },
    float   = true,
    center  = true,
    size    = { "monitor_w*0.7", "monitor_h*0.7" },
    opacity = "0.8 0.7",
})

-- Named rule for Viewer (tag)
hl.window_rule({
    name    = "Viewer (tag)",
    match   = { tag = "viewer" },
    float   = true,
    center  = true,
    opacity = "0.82 0.75",
})

-- Named rule for KooL Settings (tag)
hl.window_rule({
    name   = "KooL Settings (tag)",
    match  = { tag = "KooL-Settings" },
    float  = true,
    center = true,
})

-- Named rule for Multimedia Video (tag)
hl.window_rule({
    name    = "Multimedia Video (tag)",
    match   = { tag = "multimedia_video" },
    no_blur = true,
    opacity = "1.0",
})

-- Named rule for Games (tag)
hl.window_rule({
    name      = "Games (tag)",
    match     = { tag = "games" },
    no_blur   = true,
    fullscreen = 0,
})

-- Named rule for Ferdium
hl.window_rule({
    name   = "Ferdium",
    match  = { class = "^([Ff]erdium)$" },
    float  = true,
    center = true,
    size   = { "monitor_w*0.6", "monitor_h*0.7" },
})

-- Named rule for Calculators
hl.window_rule({
    name   = "Calculators",
    match  = { class = "(org.gnome.Calculator|qalculate-gtk)" },
    float  = true,
    center = true,
    size   = { "monitor_w*0.55", "monitor_h*0.45" },
})

-- Named rule for Thunar Dialogs
hl.window_rule({
    name   = "Thunar Dialogs",
    match  = { class = "([Tt]hunar)", title = "negative:(.*[Tt]hunar.*)" },
    float  = true,
    center = true,
})

-- Named rule for Bitwarden
hl.window_rule({
    name  = "Bitwarden",
    match = {
        class         = "^(Bitwarden)$",
        title         = "^(Bitwarden)$",
        initial_class = "^(Bitwarden)$",
        initial_title = "^(Bitwarden)$",
    },
    float  = true,
    center = true,
    size   = { "monitor_w*0.6", "monitor_h*0.6" },
})
