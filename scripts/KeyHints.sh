#!/usr/bin/env bash
# Quick Cheat Sheet viewer (yad)

BACKEND=wayland

pidof rofi >/dev/null && pkill rofi
pidof yad >/dev/null && pkill yad

GDK_BACKEND=$BACKEND yad \
    --center \
    --title="Hyprland Quick Cheat Sheet" \
    --no-buttons \
    --list \
    --column=Key: \
    --column=Description: \
    --column=Command: \
    --timeout-indicator=bottom \
"ESC" "close this app" "" " = " "SUPER KEY (Windows Key Button)" "(SUPER KEY)" \
" SHIFT K" "Searchable Keybinds" "(Search all Keybinds via rofi)" \
" SHIFT E" "Quick Settings Menu" "" \
"" "" "" \
" enter" "Terminal" "(kitty)" \
" SHIFT enter" "DropDown Terminal" " Q to close" \
" B" "Launch Browser" "(Default browser)" \
" A" "Desktop Overview" "(Overview)" \
" D" "Application Launcher" "(rofi)" \
" E" "Open File Manager" "(Thunar)" \
" S" "Web Search using rofi" "(rofi)" \
" Q" "close active window" "(not kill)" \
" Shift Q" "kills active window" "(kill)" \
" Alt V" "Clipboard Manager" "(cliphist)" \
" W" "Choose wallpaper" "(Wallpaper Menu)" \
" CTRL ALT B" "Hide/UnHide Waybar" "waybar" \
" CTRL B" "Choose waybar styles" "(waybar styles)" \
" ALT B" "Choose waybar layout" "(waybar layout)" \
" ALT R" "Reload Waybar Swaync Rofi" "" \
" SHIFT N" "Notification Panel" "(swaync / mako)" \
" Print" "screenshot" "(grim)" \
" Shift Print" "screenshot region" "(grim + slurp)" \
" Shift S" "screenshot region" "(swappy)" \
" CTRL Print" "screenshot timer 5 secs" "(grim)" \
" CTRL SHIFT Print" "screenshot timer 10 secs" "(grim)" \
"ALT Print" "Screenshot active window" "active window only" \
"CTRL ALT P" "power-menu" "(wlogout)" \
"CTRL ALT L" "screen lock" "(hyprlock)" \
"CTRL ALT Del" "Hyprland Exit" "(Exit immediately)" \
" SHIFT F" "Fullscreen" "Toggles to full screen" \
" SPACEBAR" "Toggle float" "single window" \
" ALT SPACEBAR" "Toggle all windows to float" "all windows" \
" Shift A" "Animations Menu" "Choose Animations via rofi" \
" SHIFT R" "Rofi Themes Menu" "Choose Rofi Themes via rofi" \
" SHIFT G" "Gamemode! All animations OFF or ON" "toggle" \
" ALT E" "Rofi Emoticons" "Emoticon" \
" H" "Launch this Quick Cheat Sheet" ""
