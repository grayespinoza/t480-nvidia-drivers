#!/bin/bash -eu

sudo pacman -Syu --noconfirm

sudo pacman -S --noconfirm git less base-devel dkms linux-headers

mkdir ~/aur
cd ~/aur
git clone https://aur.archlinux.org/paru.git
cd paru
makepkg -si

paru -S nvidia-580xx-dkms nvidia-580xx-utils lib32-nvidia-580xx-utils

sudo dkms autoinstall

reboot
