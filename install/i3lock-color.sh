#!/usr/bin/env bash
# Builds i3lock-color (the lock screen) from source, as Ubuntu does not package it.
# Installed under its own name, so Ubuntu's i3lock stays as the fallback.
# To update: change VERSION and run again. To remove: sudo rm /usr/local/bin/i3lock-color
set -euo pipefail
VERSION=2.13.c.5

sudo apt install git autoconf automake gcc make pkg-config libpam0g-dev libcairo2-dev \
  libfontconfig1-dev libxcb-composite0-dev libev-dev libx11-xcb-dev libxcb-xkb-dev \
  libxcb-xinerama0-dev libxcb-randr0-dev libxcb-image0-dev libxcb-util-dev libxcb-xrm-dev \
  libxkbcommon-dev libxkbcommon-x11-dev libjpeg-dev

src=$(mktemp -d)
trap 'rm -rf "${src:?}"' EXIT
git clone --quiet --depth 1 --branch "$VERSION" https://github.com/Raymo111/i3lock-color.git "$src/i3lock-color"
cd "$src/i3lock-color"
autoreconf -fi
mkdir -p build && cd build
../configure --prefix=/usr --sysconfdir=/etc
make -j"$(nproc)"
sudo install -m 755 i3lock /usr/local/bin/i3lock-color
echo "Installed: $(i3lock-color --version 2>&1)"
