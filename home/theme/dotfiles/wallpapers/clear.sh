#!/usr/bin/env bash

exec 9>/tmp/hyprpaper-wallpaper.lock
flock 9

monitor="$1"

hyprctl hyprpaper wallpaper "$monitor, ~/.theme/wallpapers/black.png,"
