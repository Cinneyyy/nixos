#!/usr/bin/env bash

exec 9>/tmp/hyprpaper-wallpaper.lock
flock 9

monitor="$1"

wallpapers=(~/.theme/wallpapers/img/*)
random_wp=${wallpapers[$RANDOM % ${#wallpapers[@]}]}

hyprctl hyprpaper wallpaper "$monitor, $random_wp, contain"
