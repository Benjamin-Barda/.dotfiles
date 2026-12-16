#!/usr/bin/env bash
# Searchable list of the "## keys | description" lines in the i3 config
pkill -x rofi && exit 0   # close it if a rofi menu is already open

sed -n 's/^## \(.*\) | \(.*\)$/\1\t\2/p' ~/.config/i3/config |
  while IFS=$'\t' read -r keys text; do
    pad=$((20 - ${#keys}))
    printf '<span color="#cba6f7"><b>%s</b></span>%*s%s\n' "$keys" "$((pad > 1 ? pad : 1))" '' "$text"
  done |
  LC_ALL=C.UTF-8 rofi -dmenu -i -markup-rows -p Shortcuts \
    -theme-str 'window { width: 46em; } listview { lines: 16; } element { padding: 0.3em 0.8em; } element selected { background-color: @surface; } element-text selected { text-color: @text; } entry { placeholder: "Type to filter"; }' \
    >/dev/null
