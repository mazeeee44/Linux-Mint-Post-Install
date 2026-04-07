# Linux Mint Post-Install Setup 🚀

![License](https://img.shields.io/badge/License-MIT-green) ![Platform](https://img.shields.io/badge/Platform-Linux-green)

A **safe, automated, and interactive post-install script** for Linux Mint and other Debian-based distributions. This script updates your system, installs essential packages, enables performance tweaks, security tools, and sets up Flatpak.

---

## Features ✨

- ✅ **System Update & Upgrade**  
- ✅ **Install essential packages**: curl, git, htop, neofetch, python3-pip, and more  
- ✅ **Performance tools**: ZRAM, TLP, Powertop, EarlyOOM, thermald  
- ✅ **Security enhancements**: UFW firewall, Fail2Ban, RKHunter  
- ✅ **Extra repos & Flatpak support**  
- ✅ **Interactive menu** with checkboxes (choose what to install)  
- ✅ **Logging**: Saves output to `~/mint-setup.log`  
- ✅ **Safe**: Stops on errors to prevent broken installs  

---

## Supported Systems 🐧

- Linux Mint 20+ / 21+  
- Ubuntu 20.04+ / 22.04+  
- Pop!_OS 20+  
- Zorin OS, elementary OS, Kali Linux  

> ⚠️ May require minor adjustments for other Debian-based distros

---

## Installation & Usage 💻

### 1. Clone the repository
```bash
git clone https://github.com/mazeeee44/Linux-Mint-Post-Install.git
cd linux-mint-postinstall
```bash
Make the script executable
chmod +x install.sh
```bash
Run the script
./install.sh
