#!/bin/bash
set -euo pipefail

# Set the time zone
ln -sf /usr/share/zoneinfo/America/New_York /etc/localtime

# Set hardware clock
hwclock --systohc

# Put locale in /etc/locale.gen and generate locales
sed -i 's/^#en_US\.UTF-8 UTF-8/en_US.UTF-8 UTF-8/' /etc/locale.gen
locale-gen

# Set language
echo "LANG=en_US.UTF-8" > /etc/locale.conf

# Set hostname and save to /etc/hostname
clear
read -rp "Enter the hostname for this computer: " HOST
echo "${HOST}" > /etc/hostname

# Create hosts file
cat <<EOF > /etc/hosts
127.0.0.1	localhost
::1		localhost
127.0.1.1	${HOST}.localdomain	${HOST}
EOF

# Set up root password
echo ""
echo "Set up root password..."
passwd

# Set up user
echo ""
echo ""
echo "Set up user..."
read -rp "Enter your username: " USERNAME
useradd -m "${USERNAME}"
echo "Enter the password for ${USERNAME}:"
passwd "${USERNAME}"
usermod -aG wheel,audio,video,optical,storage "${USERNAME}"

# Install sudo
pacman -S sudo --noconfirm
sed -i "/# %wheel ALL=(ALL:ALL) ALL/c\%wheel ALL=(ALL:ALL) ALL" /etc/sudoers

# Install grub (EFI partition is already mounted at /boot/efi by arch_install.sh)
pacman -S grub efibootmgr dosfstools os-prober mtools --noconfirm
grub-install --target=x86_64-efi --efi-directory=/boot/efi --bootloader-id=grub_uefi --recheck
grub-mkconfig -o /boot/grub/grub.cfg

# Update
pacman -Syu --noconfirm

# Install and enable network manager
pacman -S networkmanager --noconfirm
systemctl enable NetworkManager

# Configure pacman.conf
sed -i 's/^#Color$/Color\nILoveCandy/' /etc/pacman.conf
sed -i 's/^#VerbosePkgLists$/VerbosePkgLists/' /etc/pacman.conf
sed -i 's/^#ParallelDownloads/ParallelDownloads/' /etc/pacman.conf
sed -i '/^#\[multilib\]/,+1 s/^#//' /etc/pacman.conf

# Configure makepkg drop-in (use all CPU cores)
mkdir -p /etc/makepkg.conf.d
cat <<'EOF' > /etc/makepkg.conf.d/makeflags.conf
MAKEFLAGS="-j$(nproc)"
EOF

# Download 30-touchpad.conf
mkdir -p /etc/X11/xorg.conf.d
curl -fSL https://raw.githubusercontent.com/Zombant/InstallArch/master/30-touchpad.conf -o /etc/X11/xorg.conf.d/30-touchpad.conf

# Configure journald drop-in (only store 100M of journalctl data)
mkdir -p /etc/systemd/journald.conf.d
printf '[Journal]\nSystemMaxUse=100M\n' > /etc/systemd/journald.conf.d/size.conf

# Update (syncs newly enabled multilib repo)
pacman -Syu --noconfirm

# For pacman mirror updates
pacman -S reflector --noconfirm
mkdir -p /etc/xdg/reflector
curl -fSL https://raw.githubusercontent.com/Zombant/InstallArch/master/reflector.conf -o /etc/xdg/reflector/reflector.conf
systemctl enable reflector.timer

# Set up changemac service
# TODO: Provide yes or no prompt for enabling changemac on each network device
#pacman -S macchanger --noconfirm
#curl -fSL https://raw.githubusercontent.com/Zombant/InstallArch/master/changemac@.service -o /etc/systemd/system/changemac@.service
#devices=( $(ip link show | awk '{if ($1 ~ "[0-9]:") print substr($2, 1, length($2)-1) }') )
#for device in "${devices[@]}"
#do
#    case $device in
#        "e"*)
#            echo "Enabling changemac service for "$device
#            systemctl enable changemac@"$device"
#            echo ""
#            ;;
#        "w"*)
#            echo "Enabling changemac service for "$device
#            #nmcli radio wifi off
#            systemctl enable changemac@"$device"
#            #nmcli radio wifi on
#            echo ""
#            ;;
#    esac
#done

# Install and set up other necessities for a base install
pacman -S git vim openssh htop less --noconfirm

# Copy github setup script into home directory
curl -fSL https://raw.githubusercontent.com/Zombant/InstallArch/master/github_setup.sh -o "/home/${USERNAME}/github_setup.sh"
chown "${USERNAME}:${USERNAME}" "/home/${USERNAME}/github_setup.sh"
chmod +x "/home/${USERNAME}/github_setup.sh"

# Copy configs setup script into home directory
curl -fSL https://raw.githubusercontent.com/Zombant/InstallArch/master/configs_setup.sh -o "/home/${USERNAME}/configs_setup.sh"
chown "${USERNAME}:${USERNAME}" "/home/${USERNAME}/configs_setup.sh"
chmod +x "/home/${USERNAME}/configs_setup.sh"

# Install DE and other packages
clear
read -rn1 -p "Base install finished. Install other packages? [Y/n] " OTHER
case "$OTHER" in
	n|N)
		echo ""
		;;
	*)
		echo ""
		echo "Installing Packages"
		chmod +x ./other_packages.sh
		./other_packages.sh "$USERNAME"
		;;
esac

# Exit chroot
exit
