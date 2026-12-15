#!/usr/bin/env bash

sound_files=(~/.theme/meow/sounds/*)
random_sound=${sound_files[$RANDOM % ${#sound_files[@]}]}
sh -c "cvlc $random_sound --gain 0.33 --play-and-exit &>/dev/null & disown"
