#!/usr/bin/env bash

echo "Xft.dpi: 96" > ${HOME}/.Xresources
xrdb -merge ~/.Xresources
monitor="$(xrandr --listactivemonitors | grep 0: | awk '{ print $4 }')"
xrandr --output "$monitor" --mode 1920x1080
i3-msg restart
