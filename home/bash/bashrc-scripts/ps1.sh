#!/usr/bin/env bash

if [ "$EUID" -eq 0 ]; then
    __PROMPT_COLOR='\033[1;31m'
else
    __PROMPT_COLOR='\033[1;32m'
fi

PS1="\n\[$__PROMPT_COLOR\][\t \u@\H \w]\$\[\033[0m\] "
