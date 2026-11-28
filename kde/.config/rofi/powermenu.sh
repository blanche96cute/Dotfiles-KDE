#!/usr/bin/env bash

# Ícones igualados em ~43px de altura visual. size = escala, rise = ajuste vertical.
suspend="<span size='112%' rise='-305'>󰤄</span>"
logout="<span size='100%' rise='0'>󰍃<span size='20%'> </span></span>"
reboot="<span size='104%' rise='-103'>󰜉</span>"
shutdown="<span size='115%' rise='-380'>󰐥</span>"

# Obter uptime formatado
uptime="$(uptime -p | sed -e 's/up //g')"

# -markup-rows: sem isto o Rofi mostra as tags <span> literalmente
# -format i: devolve o ÍNDICE da opção (0-3), sem depender dos glifos
chosen="$(printf '%s\n' "$suspend" "$logout" "$reboot" "$shutdown" | rofi -dmenu \
    -markup-rows \
    -format i \
    -p "System | Powermenu" \
    -theme ~/.config/rofi/powermenu.rasi \
    -theme-str "textbox-uptime { str: \"Uptime: ${uptime//\"/}\"; }")"

case "$chosen" in
    0) systemctl suspend ;;
    1) loginctl terminate-user "$USER" ;;
    2) systemctl reboot ;;
    3) systemctl poweroff ;;
esac
