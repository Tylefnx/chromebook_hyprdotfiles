#!/bin/bash
STATUS_FILE="/tmp/touchscreen_status"

if [ ! -f "$STATUS_FILE" ] || [ "$(cat "$STATUS_FILE")" = "on" ]; then
    hyprctl keyword "device[elan6915:00-04f3:2d59]:enabled" false
    echo "off" > "$STATUS_FILE"
    notify-send -t 2000 "Çizim Modu" "Dokunmatik kapatıldı, sadece stylus aktif."
else
    hyprctl keyword "device[elan6915:00-04f3:2d59]:enabled" true
    echo "on" > "$STATUS_FILE"
    notify-send -t 2000 "Standart Mod" "Dokunmatik tekrar devrede."
fi
