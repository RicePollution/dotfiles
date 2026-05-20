#!/bin/bash

STATUS=$(mullvad status)
RELAY=$(echo "$STATUS" | awk '/Relay:/ {print $2}')

if echo "$STATUS" | grep -q 'Connected'; then
  echo "{\"text\": \" 󰦝 VPN\", \"class\": \"connected\", \"tooltip\": \"$RELAY\"}"
else
  echo "{\"text\": \" 󰦞 VPN\", \"class\": \"disconnected\", \"tooltip\": \"Disconnected\"}"
fi
