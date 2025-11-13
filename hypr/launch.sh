#!/bin/bash

# Keyring
eval $(/usr/bin/gnome-keyring-daemon --start)
export SSH_AUTH_SOCK

# Networking
uwsm nm-applet &

# Bar
waybar &

# Wallpaper
#uwsm app hyprpaper &
swww-daemon &

sleep .05

sww img ~/Pictures/aot_wallpaper.gif

dunst &
