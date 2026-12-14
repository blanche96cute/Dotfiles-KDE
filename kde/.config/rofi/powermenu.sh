#!/usr/bin/env bash

suspend="<span size='112%' rise='-305'>󰤄</span>"
logout="<span size='100%' rise='0'>󰍃<span size='20%'>&#160;</span></span>"
reboot="<span size='104%' rise='-103'>󰜉</span>"
shutdown="<span size='115%' rise='-380'>󰐥</span>"

uptime="$(uptime -p | sed -e 's/up //g')"

chosen="$(printf '%s\n' "$suspend" "$logout" "$reboot" "$shutdown" | rofi -dmenu \
    -markup-rows \
    -format i \
    -p "System | Powermenu" \
    -mesg "Uptime: ${uptime}" \
    -theme ~/.config/rofi/powermenu.rasi)"

case "$chosen" in
    0) systemctl suspend ;;
    1) loginctl terminate-user "$USER" ;;
    2) reboot ;;
    3) poweroff ;;
esac
