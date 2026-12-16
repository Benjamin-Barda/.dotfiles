#!/usr/bin/env bash
# Programs used by the i3 desktop (Ubuntu 26.04). Does not remove or replace GNOME.
set -euo pipefail

sudo apt install xserver-xorg x11-xserver-utils xinput arandr \
  i3 i3lock xss-lock dex autotiling lxpolkit \
  picom polybar rofi dunst kitty feh flameshot copyq copyq-plugins \
  brightnessctl playerctl pulseaudio-utils pavucontrol blueman network-manager-applet \
  papirus-icon-theme
