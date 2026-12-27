#! /usr/bin/env bash

xrandr | head -1 | grep "current 3840" \
    && $HOME/wte/dotfiles/scripts/2560x1440.sh \
    || $HOME/wte/dotfiles/scripts/3840x2160.sh
