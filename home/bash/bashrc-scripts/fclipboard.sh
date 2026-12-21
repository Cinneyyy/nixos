#!/usr/bin/env bash

_FCOPY_PWD=""
_FCOPY_FILE=""

fcopy() {
    _FCOPY_PWD="$PWD"
    _FCOPY_FILE="$1"

    wl-copy "$PWD/$1"
}

fpaste() {
    local file_name="$1"

    if [ -z "$file_name" ]; then
        file_name="$_FCOPY_FILE"
    fi

    cp -r "$(wl-paste)" "$file_name"
}

fmove() {
    local file_name="$1"

    if [ -z "$file_name" ]; then
        file_name="$_FCOPY_FILE"
    fi

    mv "$(wl-paste)" "$file_name"
}

ffcopy() {
    fcopy "$1"
    wl-copy < "$(wl-paste)"
}
