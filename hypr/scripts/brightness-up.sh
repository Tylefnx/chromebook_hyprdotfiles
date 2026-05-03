#!/bin/bash
BRIGHTNESS_PATH="/sys/class/backlight/intel_backlight"
MAX=$(cat "$BRIGHTNESS_PATH/max_brightness")
CURRENT=$(cat "$BRIGHTNESS_PATH/brightness")
STEP=$((MAX / 20))
NEW=$((CURRENT + STEP))
if [ $NEW -gt $MAX ]; then NEW=$MAX; fi
echo $NEW > "$BRIGHTNESS_PATH/brightness"
