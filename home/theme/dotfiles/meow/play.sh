#!/usr/bin/env sh
count=$(ls ./sounds/ | wc)
sound_index=$(($RANDOM % $count))
sh -c 'cvlc ./sounds/'$sound_index'.mp3 --gain 0.33 --play-and-exit &>/dev/null & disown'
