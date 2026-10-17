#!/usr/bin/env bash
# Rofi Power Menu (Type 2 - 5 Card Layout)
set -euo pipefail

theme="$HOME/.config/rofi/themes/powermenu.rasi"

# CMDs
uptime_str="$(uptime -p | sed -e 's/up //g')"

# Options (Nerd Font Icons)
lock=''
suspend=''
logout=''
reboot=''
shutdown=''

yes=''
no=''

# Rofi CMD
rofi_cmd() {
    rofi -dmenu \
        -p "Uptime: $uptime_str" \
        -mesg "Uptime: $uptime_str" \
        -theme "$theme"
}

# Confirmation CMD
confirm_cmd() {
    rofi -theme-str 'window {location: center; anchor: center; fullscreen: false; width: 350px; border-radius: 14px;}' \
        -theme-str 'mainbox {children: [ "message", "listview" ]; padding: 20px; spacing: 15px;}' \
        -theme-str 'listview {columns: 2; lines: 1; spacing: 10px;}' \
        -theme-str 'element {padding: 15px 0px; border-radius: 10px;}' \
        -theme-str 'element-text {horizontal-align: 0.5; font: "JetBrainsMono Nerd Font Bold 24";}' \
        -theme-str 'textbox {horizontal-align: 0.5; font: "JetBrainsMono Nerd Font SemiBold 14";}' \
        -dmenu \
        -p 'Confirmation' \
        -mesg 'Are you sure?' \
        -theme "$theme"
}

confirm_exit() {
    echo -e "$yes\n$no" | confirm_cmd
}

run_rofi() {
    echo -e "$lock\n$suspend\n$logout\n$reboot\n$shutdown" | rofi_cmd
}

chosen="$(run_rofi || true)"

case "${chosen:-}" in
    "$lock")
        if command -v hyprlock >/dev/null 2>&1; then
            hyprlock
        elif command -v swaylock >/dev/null 2>&1; then
            swaylock
        fi
        ;;
    "$suspend")
        if [[ "$(confirm_exit)" == "$yes" ]]; then
            systemctl suspend
        fi
        ;;
    "$logout")
        if [[ "$(confirm_exit)" == "$yes" ]]; then
            hyprctl dispatch exit || true
        fi
        ;;
    "$reboot")
        if [[ "$(confirm_exit)" == "$yes" ]]; then
            systemctl reboot
        fi
        ;;
    "$shutdown")
        if [[ "$(confirm_exit)" == "$yes" ]]; then
            systemctl poweroff
        fi
        ;;
esac
