#!/bin/bash
set -euo pipefail

# Download other scripts
curl -fSL https://raw.githubusercontent.com/Zombant/InstallArch/master/inside_system.sh -o inside_system.sh
chmod +x inside_system.sh
curl -fSL https://raw.githubusercontent.com/Zombant/InstallArch/master/other_packages.sh -o other_packages.sh
chmod +x other_packages.sh

# Sync time
echo "Syncing time..."
timedatectl set-ntp true

# Wait for timedatectl output
sleep 5

# Show disks
clear
echo ""
echo ""
echo "Format disks:"
lsblk -f

# Select and validate partitions
read -rp "Select the EFI partition (e.g. /dev/sda1): " EFI
read -rp "Select the swap partition (e.g. /dev/sda2): " SWAP
read -rp "Select the main Linux partition (e.g. /dev/sda3): " MAIN

for part in "$EFI" "$SWAP" "$MAIN"; do
    if [[ ! -b "$part" ]]; then
        echo "Error: '$part' is not a valid block device." >&2
        exit 1
    fi
done

if [[ "$EFI" == "$SWAP" || "$EFI" == "$MAIN" || "$SWAP" == "$MAIN" ]]; then
    echo "Error: EFI, swap, and main partitions must be distinct devices." >&2
    exit 1
fi

echo ""
echo "About to format:"
echo "  EFI:  $EFI (FAT32)"
echo "  Swap: $SWAP (swap)"
echo "  Root: $MAIN (ext4)"
read -rp "Continue? [y/N]: " CONFIRM
if [[ ! "$CONFIRM" =~ ^[Yy]$ ]]; then
    echo "Aborted."
    exit 1
fi

# Format partitions
mkfs.fat -F32 "$EFI"
mkswap "$SWAP"
mkfs.ext4 "$MAIN"

# Enable swap and mount partitions
swapon "$SWAP"
mount "$MAIN" /mnt
mkdir -p /mnt/boot/efi
mount "$EFI" /mnt/boot/efi

# Update keyring
pacman -Sy archlinux-keyring --noconfirm

# Detect CPU microcode
UCODE=()
if grep -q 'GenuineIntel' /proc/cpuinfo; then
    UCODE=(intel-ucode)
elif grep -q 'AuthenticAMD' /proc/cpuinfo; then
    UCODE=(amd-ucode)
fi

# Install base package, linux, firmware, and microcode
pacstrap -K /mnt base linux linux-firmware "${UCODE[@]}"

# Generate fstab file (includes root, swap, and /boot/efi)
genfstab -U /mnt >> /mnt/etc/fstab

# Copy scripts to installed system and run
cp inside_system.sh /mnt/inside_system.sh
cp other_packages.sh /mnt/other_packages.sh
chmod +x /mnt/inside_system.sh /mnt/other_packages.sh
arch-chroot /mnt ./inside_system.sh

# Clean up and unmount
rm -f /mnt/inside_system.sh /mnt/other_packages.sh
umount -R /mnt
swapoff "$SWAP"
echo "Installation finished. Remove media and reboot now."
