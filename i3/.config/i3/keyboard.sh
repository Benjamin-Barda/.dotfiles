#!/usr/bin/env bash
# Italian first, English (US) second. Click the layout in polybar to switch.
# Without this setting, ibus replaces the layout with its own.
gsettings set org.freedesktop.ibus.general use-system-keyboard-layout true
setxkbmap -layout it,us
