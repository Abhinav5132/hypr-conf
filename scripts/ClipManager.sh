#!/usr/bin/env bash
# Clipboard Manager using cliphist, rofi, and wl-copy

rofi_theme="$HOME/.config/rofi/config-clipboard.rasi"
msg='CTRL DEL = cliphist del (entry)   or   ALT DEL - cliphist wipe (all)'

pidof rofi >/dev/null && pkill rofi

while true; do
    result=$(
        rofi -i -dmenu \
            -kb-custom-1 "Control-Delete" \
            -kb-custom-2 "Alt-Delete" \
            -config "$rofi_theme" < <(cliphist list) \
            -mesg "$msg"
    )

    case "$?" in
        1)
            exit
            ;;
        0)
            [[ -z "$result" ]] && continue
            cliphist decode <<<"$result" | wl-copy
            exit
            ;;
        10)
            cliphist delete <<<"$result"
            ;;
        11)
            cliphist wipe
            ;;
    esac
done
