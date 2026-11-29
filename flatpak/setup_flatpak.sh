#!/usr/bin/env bash

set -o errexit

if [ ! "$EUID" -ne 0 ];then
  echo "Please run this script as non root"
  exit 1
fi

# flathub remote
flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo --user

# install flatpak apps
FLATPAK_FLATHUB=(
  #com.discordapp.Discord      # Discord
  #com.spotify.Client          # Spotify
  #com.valvesoftware.Steam     # Steam
  #org.zealdocs.Zeal           # zeal docs
  com.github.tchx84.Flatseal  # flatseal
  com.google.AndroidStudio    # android studio
  com.google.Chrome           # google chrome
  com.protonvpn.www           # cliente não oficial do protonvpn
  com.usebottles.bottles      # bottles
  org.audacityteam.Audacity   # audacity
  org.localsend.localsend_app
  org.telegram.desktop        # telegram
  rocks.shy.VacuumTube        # youtube with tv interface
)

flatpak install -y flathub ${FLATPAK_FLATHUB[@]} --user
