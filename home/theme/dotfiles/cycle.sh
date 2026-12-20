#!/usr/bin/env bash

__do_cycle() {
    local themes=(
        # accnt backgr field  text   muted
        "fd77d7 141221 1e1d2f eef5fd 464960" # chaos theory
        "d79921 282828 212121 ebdbb2 4d4742" # gruvbox
        "ec4c56 242933 1c222d f6d0c0 444b59" # bushido
        "41ce5c 212830 141b23 ccdae6 555f64" # github
        "ff3a32 1a0b0c 0e0506 ffaaaa 92671d" # red dragon
        "4a6fb5 191826 1e1f2f aaaacc 3a4863" # drowning
        "859900 00141a 00222b eee8d5 196966" # solarized osaka
    )

    local num_themes=${#themes[@]}

    local current
    if [[ -f ~/.theme/current ]]; then
        current=$(cat ~/.theme/current)
    else
        current=0
    fi

    current=$(((current + 1) % num_themes))
    echo $current > ~/.theme/current

    # shellcheck disable=SC2206
    local colors=(${themes[current]})
    printf 'accent=%s\nbackground=%s\nfield=%s\ntext=%s\nmuted=%s' "${colors[@]}" > ~/.theme/colors
}

__do_cycle
