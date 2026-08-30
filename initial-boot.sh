#!/usr/bin/env bash
# First-time initialization script

scriptsDir="$HOME/.config/hypr/scripts"
wallpaper="$HOME/.config/hypr/wallpaper_effects/.wallpaper_current"
kvantum_theme="catppuccin-mocha-blue"
color_scheme="prefer-dark"
gtk_theme="Flat-Remix-GTK-Blue-Dark"
icon_theme="Flat-Remix-Blue-Dark"
cursor_theme="Bibata-Modern-Ice"

if [ ! -f "$HOME/.config/hypr/.initial_startup_done" ]; then
    sleep 1

    if [ -f "$wallpaper" ]; then
        wallust run -s "$wallpaper" > /dev/null 2>&1
        "$scriptsDir/WallustSwww.sh" > /dev/null 2>&1 &
    fi

    # Set GTK dark mode and themes
    gsettings set org.gnome.desktop.interface color-scheme "$color_scheme" > /dev/null 2>&1 &
    gsettings set org.gnome.desktop.interface gtk-theme "$gtk_theme" > /dev/null 2>&1 &
    gsettings set org.gnome.desktop.interface icon-theme "$icon_theme" > /dev/null 2>&1 &
    gsettings set org.gnome.desktop.interface cursor-theme "$cursor_theme" > /dev/null 2>&1 &
    gsettings set org.gnome.desktop.interface cursor-size 24 > /dev/null 2>&1 &

    # Set kvantum theme if installed
    command -v kvantummanager &>/dev/null && kvantummanager --set "$kvantum_theme" > /dev/null 2>&1 &

    touch "$HOME/.config/hypr/.initial_startup_done"
fi
