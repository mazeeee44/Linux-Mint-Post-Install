#!/bin/bash

# Exit on errors, undefined vars, and failed pipes
set -euo pipefail

# Show error line
trap 'echo "❌ Error occurred on line $LINENO. Exiting..."' ERR

clear

echo "=============================="
echo " LINUX MINT POST-INSTALL SETUP"
echo "=============================="
echo ""

# Update system
echo "[1/6] Updating system..."
sudo apt update -y && sudo apt full-upgrade -y

# Install all packages
echo "[2/6] Installing packages..."
sudo apt install -y \
curl git build-essential wget zip unzip rar unrar \
ubuntu-restricted-extras \
htop neofetch gparted python3-pip \
ufw gufw gnome-tweaks \
zram-tools tlp powertop earlyoom preload cpufrequtils thermald fstrim bleachbit \
fail2ban rkhunter \
gnome-software-plugin-flatpak snapd gnome-software

# Enable services
echo "[3/6] Enabling services..."
sudo systemctl enable tlp
sudo systemctl enable earlyoom
sudo systemctl enable thermald
sudo systemctl enable fstrim.timer

# Enable firewall
echo "[4/6] Enabling firewall..."
sudo ufw enable

# Flatpak setup
echo "[5/6] Setting up Flatpak..."
flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo

# Done
echo ""
echo "=============================="
echo "✅ SYSTEM SETUP COMPLETE"
echo "=============================="