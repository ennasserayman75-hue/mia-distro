#!/bin/bash

set -ouex pipefail

# Copy the contents of system_files/ of the git repo to /
cp -avf "/ctx/system_files"/. /

### Desktop GNOME (Fedora bootc non ha nessun ambiente grafico)
dnf5 -y group install base-graphical gnome-desktop hardware-support printing

### Applicazioni
dnf5 -y install firefox mpv flatpak

### Servizi
systemctl enable gdm
systemctl enable podman.socket
systemctl set-default graphical.target
