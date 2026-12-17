#!/usr/bin/env bash

echo "Xft.dpi: 192" > ${HOME}/.Xresources
xrdb -merge ~/.Xresources
monitor="$(xrandr --listactivemonitors | grep 0: | awk '{ print $4 }')"
xrandr --output "$monitor" --mode 3840x2160
i3-msg restart
