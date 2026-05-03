#!/bin/bash
if [ "$(cat /sys/class/backlight/intel_backlight/bl_power 2>/dev/null)" != "0" ]; then cat /sys/class/backlight/intel_backlight/brightness 2>/dev/null; else echo "0"; fi
