#!/bin/bash
KBD_PATH="/sys/class/leds/chromeos::kbd_backlight"
MAX=$(cat "$KBD_PATH/max_brightness")
CURRENT=$(cat "$KBD_PATH/brightness")
STEP=10
NEW=$((CURRENT + STEP))
if [ $NEW -gt $MAX ]; then NEW=$MAX; fi
echo $NEW > "$KBD_PATH/brightness"
