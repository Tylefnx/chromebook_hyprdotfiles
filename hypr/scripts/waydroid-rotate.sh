#!/bin/bash

# Waydroid auto-rotate by restarting with new resolution
# Usage: ./waydroid-rotate.sh

cleanup() {
    kill "$PID" 2>/dev/null
    exit 0
}
trap cleanup SIGINT SIGTERM

check_dbus() {
    gdbus call --system --dest net.hadess.SensorProxy --object-path /net/hadess/SensorProxy \
        --method net.hadess.SensorProxy.ClaimAccelerometer >/dev/null 2>&1
}

get_orientation() {
    gdbus call --system --dest net.hadess.SensorProxy --object-path /net/hadess/SensorProxy \
        --method org.freedesktop.DBus.Properties.Get \
        net.hadess.SensorProxy AccelerometerOrientation 2>/dev/null | \
        grep -oP "(?<=').*(?=')" || echo "normal"
}

run_as_root() {
    doas su -c "$1" 2>/dev/null
}

set_rotation() {
    local orientation="$1"
    local width height
    
    case "$orientation" in
        left-up|right-up)
            width=912
            height=1366
            ;;
        normal|bottom-up)
            width=1366
            height=912
            ;;
        *)
            return
            ;;
    esac
    
    # Set android resolution
    run_as_root "waydroid shell wm size ${width}x${height}"
    run_as_root "waydroid prop set persist.waydroid.width $width"
    run_as_root "waydroid prop set persist.waydroid.height $height"
    
    echo "$(date '+%H:%M:%S') $orientation -> ${width}x${height}"
    
    # Restart waydroid to apply new size
    waydroid session stop 2>/dev/null
    sleep 1
    waydroid session start 2>/dev/null
    sleep 3
    
    # Bring to front
    hyprctl dispatch focuswindow class:Waydroid 2>/dev/null
}

check_dbus
LAST_ORIENTATION=""

while true; do
    ORIENTATION=$(get_orientation)
    
    if [ "$ORIENTATION" != "$LAST_ORIENTATION" ]; then
        set_rotation "$ORIENTATION"
        LAST_ORIENTATION="$ORIENTATION"
    fi
    
    sleep 0.5
done