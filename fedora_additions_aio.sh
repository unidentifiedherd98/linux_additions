#!/bin/bash

# Update system repositories and upgrade packages
sudo dnf upgrade --refresh -y

# Install main applications via DNF
# Note: 'synaptic' is Debian/Ubuntu-specific and has been removed.
# (Make sure RPM Fusion is enabled if installing VLC via DNF, or install it via Flatpak)
sudo dnf install -y git curl vim vlc flatpak fastfetch htop gimp nmap python3-pip gnome-tweaks

# Add the Flathub repository if it isn't already there (It should be)
flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo

# Install applications via Flatpak
flatpak install -y flathub io.github.kolunmi.Bazaar

# Install your favorite browser, Zen
flatpak install -y flathub app.zen_browser.zen

# Install the Zed text editor
curl -f https://zed.dev/install.sh | sh

# Install the ArtCraft Suite (Fedora uses .rpm files instead of .deb)
sudo dnf install -y ./artcraft-launcher-*-linux-x86_64.rpm

# Install PrusaSlicer (Beta)
flatpak install -y flathub-beta com.prusa3d.PrusaSlicer
