#!/bin/bash
# Network status with SSID - compact version

export LANG=C
export LC_ALL=C

if ! command -v iwctl >/dev/null 2>&1; then
    echo "❌"
    exit 0
fi

info=$(iwctl station wlan0 show 2>/dev/null | sed -e 's/\x1b\[[0-9;]*m//g')

if echo "$info" | grep -q "State.*connected"; then
    ssid=$(echo "$info" | grep "Connected network" | sed 's/.*Connected network[[:space:]]*//' | sed 's/[[:space:]]*$//')
    if [ -n "$ssid" ] && [ "$ssid" != "--" ]; then
        # Trim and limit length
        ssid=$(echo "$ssid" | xargs)
        if [ ${#ssid} -gt 16 ]; then
            ssid="${ssid:0:11}…"
        fi
        echo " $ssid"
    else
    echo ""
    fi
else
    echo "📶"
fi
