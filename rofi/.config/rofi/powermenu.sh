#!/usr/bin/env bash
choice=$(printf '%s\n' Lock 'Log out' Suspend Restart 'Shut down' |
  rofi -dmenu -i -p Power -theme-str 'window { width: 18em; } listview { lines: 5; }')

case "$choice" in
  Lock) loginctl lock-session ;;
  'Log out') i3-msg exit ;;
  Suspend) systemctl suspend ;;
  Restart) systemctl reboot ;;
  'Shut down') systemctl poweroff ;;
esac
