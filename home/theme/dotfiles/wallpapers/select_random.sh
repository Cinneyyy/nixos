#!/usr/bin/env bash

monitor="$1"

wallpapers=(~/.theme/wallpapers/img/*)
random_wp=${wallpapers[$RANDOM % ${#wallpapers[@]}]}

hyprctl hyprpaper wallpaper "$monitor, $random_wp,"
