#!/bin/bash

#automatic niri wallpaper switcher through swaybg

folder=$1
timeLimitSec=$2

killall swaybg 2>/dev/null
oPid=""
nPid=""

while [ true ]; do
    # Source - https://stackoverflow.com/a/45955319
    # Posted by scai, modified by community. See post 'Timeline' for change history
    # Retrieved 2026-12-19, License - CC BY-SA 3.0

    file=$(sh -c "cd $folder; shuf -ezn 1 * | xargs -0 -n1 echo") #what the fuck, bash always keeps me guessing how to do shit
    
    swaybg -m fill -i "$folder/$file" & 
    nPid=$!

    sleep 0.5
    if [ "$oPid" != "" ]; then
        kill $oPid
    fi
    oPid=$nPid

    sleep "$timeLimitSec"
done