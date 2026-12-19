#!/bin/bash

LIBFOLDER="$(dirname "$(readlink -f "$0")")/subLibs"
#echo "$LIBFOLDER"

args=("$@")
argCount=${#args[@]}

i=0

if [ $argCount -eq 0 ]; then
    echo "No args were passed."
    exit 0;
fi

while [ $i -lt $argCount ]; do
    if [ "${args[i]}" = "-lc" ]; then
        source "$LIBFOLDER/LineCounter.sh" "${args[i+1]}"
        i=$((i + 1))
    elif [ "${args[i]}" = "-bs" ]; then
        source "$LIBFOLDER/BrightnessSet.sh" "${args[i+1]}"
        i=$((i + 1))
    elif [ "${args[i]}" = "-nws" ]; then
        source "$LIBFOLDER/NiriWallpaperSwither.sh" "${args[i+1]}" "${args[i+2]}"
        i=$((i + 2))
    else
        echo "Unknown input ${args[i]}"
        exit 1
    fi
    
    #mv forward
    i=$((i + 1))
done