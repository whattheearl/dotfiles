#!/usr/bin/env bash

echo "Xft.dpi: 128" > ${HOME}/.Xresources
xrdb -merge ~/.Xresources
monitor="$(xrandr --listactivemonitors | grep 0: | awk '{ print $4 }')"
xrandr --output "$monitor" --mode 2560x1440
i3-msg restart
