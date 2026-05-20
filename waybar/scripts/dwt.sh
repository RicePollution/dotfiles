#!/bin/bash

STATE_FILE="/tmp/dwt_state"
STATE="$(cat "$STATE_FILE" 2>/dev/null || echo "enabled")"

if [ "$STATE" = "enabled" ]; then
    echo '{"text":"󰟸","tooltip":"DWT: enabled","class":"enabled"}'
else
    echo '{"text":"󰤳","tooltip":"DWT: disabled","class":"disabled"}'
fi
