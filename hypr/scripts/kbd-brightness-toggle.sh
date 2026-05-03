#!/bin/bash
KBD_PATH="/sys/class/leds/chromeos::kbd_backlight"
CURRENT=$(cat "$KBD_PATH/brightness")
MAX=$(cat "$KBD_PATH/max_brightness")
if [ $CURRENT -eq 0 ]; then
    echo $MAX > "$KBD_PATH/brightness"
else
    echo 0 > "$KBD_PATH/brightness"
fi
