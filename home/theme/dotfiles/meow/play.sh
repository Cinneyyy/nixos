#!/usr/bin/env bash
count=$(find ~/.theme/meow/sounds/*.mp3 | wc)
sound_index=$RANDOM%$count
sh -c 'cvlc ./sounds/'"$sound_index"'.mp3 --gain 0.33 --play-and-exit &>/dev/null & disown'
