#!/bin/bash


DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "==> Installing official packages..."
sudo pacman -S --needed --noconfirm - < "$DOTFILES/pkglist.txt"
