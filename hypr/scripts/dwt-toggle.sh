#!/bin/bash

STATE_FILE="/tmp/dwt_state"

# Default to enabled if state file doesn't exist
CURRENT="$(cat "$STATE_FILE" 2>/dev/null || echo "enabled")"

if [ "$CURRENT" = "enabled" ]; then
    hyprctl keyword input:touchpad:disable_while_typing false
    echo "disabled" > "$STATE_FILE"
    notify-send -i input-touchpad "Touchpad DWT" "Disable-while-typing disabled"
else
    hyprctl keyword input:touchpad:disable_while_typing true
    echo "enabled" > "$STATE_FILE"
    notify-send -i input-touchpad "Touchpad DWT" "Disable-while-typing enabled"
fi

pkill -RTMIN+8 waybar
