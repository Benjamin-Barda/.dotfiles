#!/usr/bin/env bash
# Tap to click and natural scrolling, as in GNOME
for id in $(xinput list --id-only); do
  if xinput list-props "$id" 2>/dev/null | grep -q 'libinput Tapping Enabled ('; then
    xinput set-prop "$id" 'libinput Tapping Enabled' 1
    xinput set-prop "$id" 'libinput Natural Scrolling Enabled' 1
  fi
done
