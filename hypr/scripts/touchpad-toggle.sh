#!/bin/bash
# Toggle touchpad for Chromebook (elan-touchpad)
if hyprctl devices | grep -A10 "elan-touchpad" | grep -q "enabled: true"; then
    hyprctl keyword "input:touchpad:disable" true
else
    hyprctl keyword "input:touchpad:disable" false
fi
