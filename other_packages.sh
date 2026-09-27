#!/bin/bash

# Command line arguments:
# --test    Do not install packages, only test that the script is up to date
# --show-all   Used with test mode to show included packages

pacman -S dialog --noconfirm

# System Basics:
PACKAGES+=($(dialog --stdout --checklist "System Basics:" 80 80 9 \
ntfs-3g "FOSS implementation of NTFS filesystem" on \
cifs-utils "Tools for CIFS filesystem (Samba)" on \
fuse "Allow mounting filesystems" on \
dunst "Notification daemon" on \
libnotify "Notification library" on \
base-devel "Group of packages for AUR" on \
paru-bin "(AUR) AUR Helper" on \
snapd "(AUR) For installing snap packages" on \
flatpak "Flatpak app manager" on
))

# System utilities:
PACKAGES+=($(dialog --stdout --checklist "System Utilities:" 80 80 21 \
zip "Creating/modifying .zip files" on \
unzip "Extracting/viewing .zip files" on \
udisks2 "Mount/unmount storage" on \
eza "Better ls" on \
bat "Better cat" on \
procs "Better ps" on \
prettyping "Better ping" on \
wget "Download files" on \
htop "Process viewer" on \
iftop "View traffic on network" on \
starship "Cross-shell prompt" on \
tlp "Battery Manager" on \
tlpui "GUI for tlp" on \
jq "Command line JSON" on \
atool "Archive manager script" on \
inetutils "Provides telnet command" on \
cpupower "Tune processor speeds" on \
cheese "GNOME Camera Utility" on \
tmux "Terminal multiplexer" on \
reflector "Retrieve latest pacman mirror list" on \
gparted "GUI disk partition manager" on
))

# X11
PACKAGES+=($(dialog --stdout --checklist "X11 Core:" 80 80 12 \
xorg "Xorg graphics server package group" on \
xorg-xinit "Manually start Xorg server" on \
xorg-xsetroot "Change cursor" on \
picom "X Compositor" on \
xdotool "Automate keyboard/mouse" on \
arandr "Graphical front of xrandr" on \
xclip "X clipboard functionality" on \
xlockmore "X screensaver and lock screen" on \
slock "Simple X lock screen" on \
maim "X11 Screenshot" on \
blugon "(AUR) Blue light filter for X" on \
lxappearance "X GTK theme switcher" on \
))

# X11 Desktop Environments, Window Managers:
PACKAGES+=($(dialog --stdout --checklist "X11 Desktops/Window Managers:" 50 80 12 \
xmonad "X Tiling window manager" on \
xmonad-contrib "Extentions for Xmonad" on \
xmobar "Minimal statusbar (for xmonad)" on \
cabal-install "Command-line interface for Cabal and Hackage" on \
xfce4 "GTK3 desktop environment" on \
plank "Simple dock (for xfce)" on \
bspwm "Tiling Window manager" on \
polybar "Status bar for bspwm" on \
sxhkd "X hotkey daemon (for bspwm)" on \
kdocker "Dock any window" on \
dmenu "Plain X run launcher" on \
trayer "GTK2-based system tray" on \
))

# General UI:
PACKAGES+=($(dialog --stdout --checklist "General UI:" 30 80 3 \
sddm "QML-based login-manager" on \
network-manager-applet "Tray icon for network-manager" on \
rofi "Window switcher and run launcher" on
))

# Plasma
PACKAGES+=($(dialog --stdout --checklist "Login Managers/Lock Screens:" 10 80 7 \
plasma-desktop "KDE Plasme DE" on \
kscreen "Display settings" on \
plasma-pa "Volume tray icon" on \
sddm "QML-based login-manager" on \
sddm-kcm "QML-based login-manager" on \
spectacle "Plasma screenshot" on \
konsave "Plasma config saver" on
))

# Themes/Wallpapers/Icons/Fonts:
PACKAGES+=($(dialog --stdout --checklist "Appearance:" 30 80 17 \
ttf-mononoki-nerd "Font" on \
ttf-roboto-mono-nerd "Main font" on \
ttf-ubuntu-font-family "Ubuntu fonts" on \
ttf-ms-fonts "(AUR) Microsoft fonts" on \
ttf-vista-fonts "(AUR) Microsoft fonts" on \
noto-fonts-emoji "Emoji font" on \
xorg-fonts-misc "Xorg fonts" on \
xorg-xlsfonts "List available X fonts" on \
xorg-xfontsel "Tool for selecting font names" on \
archlinux-wallpaper "Arch wallpaper pack" on \
qt5ct "Qt5 theme switcher" on \
breeze-gtk "Breeze GTK2 and GTK3 theme" on \
breeze-icons "Breeze theme icons" on \
arc-gtk-theme "Arc GTK2, GTK3, GTK4 theme" on \
materia-gtk-theme "Material design theme" on \
arc-icon-theme "Arc icon theme" on \
papirus-icon-theme "Papirus icon theme" on
))


# Pulse Audio:
PACKAGES+=($(dialog --stdout --checklist "(Deprecated) Pulse Audio:" 20 80 5 \
pulseaudio "General-purpose sound server" off \
pulseaudio-alsa "For pulseaudio to manage ALSA" off \
pulseaudio-bluetooth "Pulseaudio bluetooth audio support" off \
pulseaudio-jack "Pulseaudio JACK sink, source, dbus" off \
pulseaudio-equalizer "Pulseaudio equalizer" off
))

# Audio Setup:
PACKAGES+=($(dialog --stdout --checklist "Audio/Bluetooth Setup:" 20 80 11 \
pipewire "New audio system" on \
pipewire-pulse "Pulseaudio compatability" on \
pipewire-alsa "ALSA compatability" on \
pipewire-jack "JACK compatability" on \
wireplumber "Session manager for pipewire" on \
pasystray "Tray icon for pulseaudio/pipewire-pulse (not required for DE)" on \
pavucontrol "Graphical pulseaudio/pipewire-pulse control" on
alsa-utils "ALSA utilities" on \
bluez "Bluetooth protocol stack" on \
bluez-utils "Bluetooth utility" on \
blueman "Bluetooth manager" on
))

# Browsers:
PACKAGES+=($(dialog --stdout --checklist "Browsers:" 20 80 2 \
brave-bin "(AUR) Privacy fork of chromium" on \
firefox "" on \
))

# Communication:
PACKAGES+=($(dialog --stdout --checklist "Communication:" 15 80 2 \
discord "" on \
zoom "(AUR)" on \
))

# Network/Internet Tools
PACKAGES+=($(dialog --stdout --checklist "Network/Internet Tools:" 20 80 7 \
putty "SSH/Telnet client" on \
qbittorrent "Bittorrent client" on \
syncthing "P2P file sync" on \
tailscale "VPN mesh" on \
openbsd-netcat "Includes nc command" on \
wireshark-qt "GUI network traffic and protocol analyzer" on \
nmap "Network discovery and security" on \
))

# Games:
PACKAGES+=($(dialog --stdout --checklist "Games:" 15 80 5 \
steam "" on \
ttf-liberation "Font needed for steam" on \
minecraft-launcher "(AUR)" on \
nbtexplorer-bin "(AUR) Open .nbt files for minecraft" on \
bs-manager-bin "(AUR) Mod manager for beat saber" on
))

# Document/Text Editors:
PACKAGES+=($(dialog --stdout --checklist "Document/Text Editors:" 40 80 6 \
libreoffice-fresh "" on \
vscodium-bin "(AUR) Open source version of VSCode" \
neovim "Better vim" on \
emacs "Complicated editor" on \
gedit "Graphical text editor" on \
nano "Terminal text editor" on \
))

# Development:
PACKAGES+=($(dialog --stdout --checklist "Development:" 40 80 21 \
android-studio "(AUR)" on \
arduino "Arduino CLI" on \
arduino-ide-bin "(AUR) Arduino GUI" on \
valgrind "Memory leak checker" on \
rust "" on \
jre-openjdk "OpenJDK full java runtime environment" on \
python-pipx "Python package manager (Arch)" on \
uvicorn "ASGI server (to be used with python)" on \
unityhub "(AUR) Unity game engine installer" on \
dotnet-runtime ".NET Core runtime (needed for unity)" on \
dotnet-sdk ".NET Core sdk (needed for unity)" on \
mono-msbuild "Xamarin implementation of MS build system" on \
mono "Implementation of .NET platform" on \
imlib "Image library for C" on \
nasm "x86 Assembler" on \
portaudio "Audio I/O library" on \
nodejs "" on \
ghidra "Software reverse engineering tool" on \
dfu-programmer "Programmer for Atmel Chips with USB Bootloader" on \
stm32cubeide "(AUR) IDE for STM32 microcontrollers" on \
cmake "Cross-platform make system" on
))

# Graphics/Design:
PACKAGES+=($(dialog --stdout --checklist "Graphics/Design:" 20 80 6 \
gimp "Powerful image editor" on \
inkscape "Vector Image editor" on \
blender "3D graphics creation" on \
freecad "Parametric CAD" on \
imagemagick "Image viewing/manipulation" on \
rawtherapee "Raw image processing" on
))

# Audio Editors:
PACKAGES+=($(dialog --stdout --checklist "Audio Editors:" 20 80 2 \
audacity "" on \
sox "Audio manipulation tools" on
))

# Music:
PACKAGES+=($(dialog --stdout --checklist "Music:" 20 80 13 \
moc-pulse-svn "(AUR) Terminal music player" on \
spotify-launcher "" on \
polybar-spotify-module "(AUR)" on \
qsynth "Qt GUI for fluidsynth" on \
qpwgraph "Qt GUI front-end for pipewire-jack" on \
musescore "Sheet music creation" on \
guitarix "Guitar amp and FX using jack" on \
lmms "DAW" on \
ardour "DAW" on \
surge-xt "MIDI Synth" on \
rtcqs "(AUR) Script to test system for realtime performance" on
))

# Calculators:
PACKAGES+=($(dialog --stdout --checklist "Calculators:" 15 80 3 \
qalculate-gtk "GUI and terminal calculator" on \
octave "FOSS matlab" on \
gcc-fortran "Needed for octave" on
))

# Virtual Machines:
PACKAGES+=($(dialog --stdout --checklist "Virtual Machines:" 30 80 2 \
#TODO: Update qemu
#qemu "" on \
#virt-manager "Front-end for qemu" on \
#ebtables "Needed for qemu" on \
#dnsmasq "Needed for qemu" on \
virtualbox "" on \
virtualbox-host-modules-arch "Needed for virtualbox" on
))

# Terminals:
PACKAGES+=($(dialog --stdout --checklist "Terminals:" 15 80 3 \
alacritty "" on \
xterm "Basic X terminal" on \
cool-retro-term "Cathode-display terminal" on
))

# File Managers:
PACKAGES+=($(dialog --stdout --checklist "File Managers:" 30 80 4 \
pcmanfm "GTK file manager" on \
lf "Terminal file manager" on \
filezilla "FTP, FTPS, SFTP client" on \
thunar "xfce FM (installed by xfdesktop)" on
))

# Documents:
PACKAGES+=($(dialog --stdout --checklist "Document Viewers/Tools:" 15 80 5 \
atril "Document viewer" on \
zathura "Minimal document viewer" on \
zathura-pdf-mupdf "PDF support for zathura" on \
poppler "PDF rendering library" on \
joplin-appimage "(AUR) Note-taking app" on
))

# Media players:
PACKAGES+=($(dialog --stdout --checklist "Media Players:" 15 80 5 \
feh "Very basic image viewer" on \
gwenview "Plasma image viewer" on \
vlc "Media player" on \
mpv "Video player" on \
mpg123 "Audio player" on
))

# SDR
PACKAGES+=($(dialog --stdout --checklist "SDR:" 50 80 7 \
gqrx "SDR Receiver" on \
sdrpp-git "(AUR) SDR Reciever" on \
multimon-ng "Decode POCSAG pager signals" on \
adsb_deku "Plot ADS-B flight data" on \
dump1090 "(AUR) Decode ADS-B signals" on \
dump1090_rs "Decode ADS-B signals (rust version)" on \
soapyrtlsdr "Needed for soapy SDR driver for RTL-SDR" on \
))

# Other Apps
PACKAGES+=($(dialog --stdout --checklist "Other Apps:" 50 80 21 \
stellarium "Planetarium software" on \
baobab "GUI directory tree analyzer" on \
android-file-transfer "Android MTP client" on \
scrcpy "Display and control android device" on \
grub-customizer "GUI grub2 settings manager" on \
shellcheck "Shell script analysis" on \
calcurse "Calendar and organizer" on \
keepassxc "Password organizer" on \
yt-dlp "Download youtube audio and video" on \
minicom "Serial communication" on \
kiwix-desktop "Offline reader for web content (expecially wikipedia)" on \
macchanger "Change MAC address" on \
newsboat "Terminal RSS/atom feed reader" on \
anki "Flash card program" on \
rpi-imager "Flash images to card for RPi" on \
ltspice "(AUR) SPICE simulator" on \
kicad "Electronic schematic and PCB design tools" on \
kicad-library "KiCAD symbol, footprint, and template libraries" on \
kicad-library-3d "KiCAD 3D model libraries" on \
wike "Wikipedia viewer" on \
fzf "Fuzzy search" on
))

# Fun stuff:
PACKAGES+=($(dialog --stdout --checklist "Fun stuff:" 20 80 7 \
glava "Audio spectrum visualizer" on \
cmatrix "Matrix terminal" on \
doge "doge" on \
figlet "Large letters from text" on \
lolcat "Rainbows" on \
fastfetch "Display system info" on \
xorg-xeyes "Eyeballs" on
))

if [ "$1" = "--test" ]; then
    echo "Checking for untracked packages and groups..."
    packagesExpanded=()
    for item in "${PACKAGES[@]}"
    do
        # If item is a package
        pacman -Qi "$item" &>/dev/null
        if [ $? -eq 0 ]; then
            packagesExpanded+=("$item")
            continue
        fi
        # If item is a group
        groupPackages=($(pacman -Sgq "$item"))
        if [ $? -eq 0 ]; then
            packagesExpanded+=("${groupPackages[@]}")
        fi
    done

    INSTALLED_PACKAGES=($(pacman -Qe | awk {'print $1'}))
    for item in "${INSTALLED_PACKAGES[@]}"
    do
        if printf '%s\0' "${packagesExpanded[@]}" | grep -Fxqz -- "$item"; then
            if [ "$2" = "--show-all" ]; then
                printf '\e[0;32m%s: in script\n' $item
            fi
        else
            printf '\e[0;31m%s: not in script\n' $item
        fi
    done

    exit 0
fi

for item in "${PACKAGES[@]}"
do
    case "$item" in
        brave-bin | android-studio | paru-bin | zoom | joplin-appimage | blugon | minecraft-launcher |  moc-pulse-svn | ttf-ms-fonts | ttf-vista-fonts | unityhub | nbtexplorer-bin | polybar-spotify-module | rtcqs | ltspice | stm32cubeide | sdrpp-git | dump1090 | vscodium-bin | snapd | arduino-ide-bin)
            location=$(pwd)
            mkdir /home/${1}/clones/
            cd /home/${1}/clones/
            git clone https://aur.archlinux.org/${item}.git
            chown ${1} ${item}
            cd ${item}
            sudo -u ${1} makepkg -si --noconfirm
            cd location
            ;;
        *)
            pacman -S $item --noconfirm ;;
    esac

    case "$item" in
        sddm)
            systemctl enable sddm ;;
        pulseaudio)
            pulseaudio --check
            pulseaudio -D
            ;;
        qemu)
            systemctl enable --now libvirtd
            usermod -G libvirt -a ${1}
            ;;
        snapd)
            systemctl enable --now snapd.socket
            ln -s /var/lib/snapd/snap /snap
            ;;
        syncthing)
            systemctl enable --now syncthing@$USER.service
            ;;
    esac
done

systemctl enable --now bluetooth.service

# Changing brightness for devices with brightness setting
# TODO: Move this to inside_system.sh
mkdir -p /etc/udev/rules.d
touch /etc/udev/rules.d/backlight.rules
echo "ACTION==\"add\", SUBSYSTEM==\"backlight\", RUN+=\"/usr/bin/chgrp video /sys/class/backlight/%k/brightness\"" > /etc/udev/rules.d/backlight.rules
echo "ACTION==\"add\", SUBSYSTEM==\"backlight\", RUN+=\"/usr/bin/chmod g+w /sys/class/backlight/%k/brightness\"" >> /etc/udev/rules.d/backlight.rules

exit 0
