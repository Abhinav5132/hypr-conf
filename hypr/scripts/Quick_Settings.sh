#!/usr/bin/env bash
# Quick Settings menu (SUPER SHIFT E)

SCRIPTSDIR="$HOME/.config/hypr/scripts"
# shellcheck source=/dev/null
. "$SCRIPTSDIR/_config_defaults.sh"

configs="$HOME/.config/hypr/configs"
UserConfigs="$HOME/.config/hypr/UserConfigs"
rofi_theme="$HOME/.config/rofi/config-edit.rasi"
msg='Choose an option:'
iDIR="$HOME/.config/hypr/assets/images"

show_info() {
    if [[ -f "$iDIR/info.png" ]]; then
        notify-send -i "$iDIR/info.png" "Info" "$1"
    else
        notify-send "Info" "$1"
    fi
}

menu() {
    cat <<EOF
--- USER CONFIGS ---
Edit User Defaults
Edit User Keybinds
Edit User Startup Apps
Edit User Decorations
Edit User Animations
--- SYSTEM DEFAULTS ---
Edit System Default Keybinds
Edit System Default Startup Apps
Edit System Default Settings
--- UTILITIES ---
Choose Kitty Terminal Theme
Choose Ghostty Terminal Theme
Configure Monitors (nwg-displays)
GTK Settings (nwg-look)
QT Apps Settings (qt6ct)
Choose Hyprland Animations
Choose Monitor Profiles
Choose Rofi Themes
Search Keybinds
Toggle Waybar Weather units (C/F)
Toggle Game Mode
Switch Dark-Light Theme
Set SDDM Wallpaper
EOF
}

main() {
    choice=$(menu | rofi -i -dmenu -config "$rofi_theme" -mesg "$msg")
    [[ -z "$choice" ]] && return

    case "$choice" in
        "Edit User Defaults") file="$UserConfigs/UserDefaults.lua" ;;
        "Edit User Keybinds") file="$UserConfigs/UserKeybinds.lua" ;;
        "Edit User Startup Apps") file="$UserConfigs/Startup_Apps.lua" ;;
        "Edit User Decorations") file="$UserConfigs/UserDecorations.lua" ;;
        "Edit User Animations") file="$UserConfigs/UserAnimations.lua" ;;
        "Edit System Default Keybinds") file="$configs/Keybinds.lua" ;;
        "Edit System Default Startup Apps") file="$configs/Startup_Apps.lua" ;;
        "Edit System Default Settings") file="$configs/SystemSettings.lua" ;;
        "Choose Kitty Terminal Theme") "$SCRIPTSDIR/Kitty_themes.sh" ;;
        "Choose Ghostty Terminal Theme") "$SCRIPTSDIR/Ghostty_themes.sh" ;;
        "Configure Monitors (nwg-displays)") command -v nwg-displays &>/dev/null && nwg-displays || show_info "Install nwg-displays first" ;;
        "GTK Settings (nwg-look)") command -v nwg-look &>/dev/null && nwg-look || show_info "Install nwg-look first" ;;
        "QT Apps Settings (qt6ct)") command -v qt6ct &>/dev/null && qt6ct || show_info "Install qt6ct first" ;;
        "Choose Hyprland Animations") "$SCRIPTSDIR/Animations.sh" ;;
        "Choose Monitor Profiles") "$SCRIPTSDIR/MonitorProfiles.sh" ;;
        "Choose Rofi Themes") "$SCRIPTSDIR/RofiThemeSelector.sh" ;;
        "Search Keybinds") "$SCRIPTSDIR/KeyBinds.sh" ;;
        "Toggle Waybar Weather units (C/F)") "$SCRIPTSDIR/Toggle-weather-waybar-units.sh" ;;
        "Toggle Game Mode") "$SCRIPTSDIR/GameMode.sh" ;;
        "Switch Dark-Light Theme") "$SCRIPTSDIR/DarkLight.sh" ;;
        "Set SDDM Wallpaper") "$SCRIPTSDIR/sddm_wallpaper.sh" --normal ;;
        *) return ;;
    esac

    if [[ -n "$file" && -f "$file" ]]; then
        ${term:-kitty} -e "${edit:-nvim}" "$file"
    fi
}

pidof rofi >/dev/null && pkill rofi
main
