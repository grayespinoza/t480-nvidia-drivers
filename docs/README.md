# T480 NVIDIA Drivers

## Prerequisites

```shell
sudo pacman -Syu --noconfirm

sudo pacman -S --noconfirm git less base-devel dkms linux-headers
```

## Paru

```shell
mkdir ~/aur
cd ~/aur
git clone https://aur.archlinux.org/paru.git
cd paru
makepkg -si
```

## Pascal Drivers

```shell
paru -S nvidia-580xx-dkms nvidia-580xx-utils lib32-nvidia-580xx-utils

sudo dkms autoinstall

reboot
```

## Flatpak Steam

```shell
flatpak update

flatpak override --user \
  --env=__NV_PRIME_RENDER_OFFLOAD=1 \
  --env=__GLX_VENDOR_LIBRARY_NAME=nvidia \
  com.valvesoftware.Steam
```
