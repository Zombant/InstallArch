#!/bin/bash

# Command line arguments:
# --test    Do not install packages, only test that the script is up to date
# --show-all   Used with test mode to show included packages

# Ensure a username or argument is passed
if [ -z "$1" ]; then
    echo "Error: You must provide a username or --test as the first argument."
    echo "Usage: sudo ./other_packages.sh <username>"
    exit 1
fi

command -v dialog &>/dev/null || pacman -S --needed --noconfirm dialog

PACKAGES=()

# System Basics:
PACKAGES+=($(dialog --stdout --checklist "System Basics:" 0 0 0 \
ntfs-3g "FOSS implementation of NTFS filesystem" on \
cifs-utils "Tools for CIFS filesystem (Samba)" on \
fuse3 "Allow mounting filesystems (FUSE 3)" on \
fuse2 "Legacy FUSE 2 (needed for AppImages)" on \
dunst "Notification daemon" on \
libnotify "Notification library" on \
base-devel "Group of packages for AUR" on \
paru-bin "(AUR) AUR Helper" on \
flatpak "Flatpak app manager" on \
docker "Program containers" on
))

# System utilities:
PACKAGES+=($(dialog --stdout --checklist "System Utilities:" 0 0 0 \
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
PACKAGES+=($(dialog --stdout --checklist "X11 Core:" 0 0 0 \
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
PACKAGES+=($(dialog --stdout --checklist "X11 Desktops/Window Managers:" 0 0 0 \
xmonad "X Tiling window manager" on \
xmonad-contrib "Extentions for Xmonad" on \
xmobar "Minimal statusbar (for xmonad)" on \
cabal-install "Command-line interface for Cabal and Hackage" on \
xfce4 "GTK3 desktop environment" on \
plank "Simple dock (for xfce)" on \
bspwm "Tiling Window manager" on \
polybar "Status bar for bspwm" on \
sxhkd "X hotkey daemon (for bspwm)" on \
kdocker "(AUR) Dock any window" on \
dmenu "Plain X run launcher" on \
trayer "(AUR) GTK2-based system tray" on \
))

# General UI:
PACKAGES+=($(dialog --stdout --checklist "General UI:" 0 0 0 \
sddm "QML-based login-manager" on \
network-manager-applet "Tray icon for network-manager" on \
rofi "Window switcher and run launcher" on
))

# Plasma
PACKAGES+=($(dialog --stdout --checklist "Plasma:" 0 0 0 \
plasma-desktop "KDE Plasma DE" on \
kscreen "Display settings" on \
plasma-pa "Volume tray icon" on \
sddm-kcm "KDE config module for SDDM" on \
spectacle "Plasma screenshot" on \
konsave "(AUR) Plasma config saver" on
))

# Themes/Wallpapers/Icons/Fonts:
PACKAGES+=($(dialog --stdout --checklist "Appearance:" 0 0 0 \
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
qt6ct "Qt6 theme switcher" on \
breeze-gtk "Breeze GTK2 and GTK3 theme" on \
breeze-icons "Breeze theme icons" on \
arc-gtk-theme "Arc GTK2, GTK3, GTK4 theme" on \
materia-gtk-theme "Material design theme" on \
arc-icon-theme "Arc icon theme" on \
papirus-icon-theme "Papirus icon theme" on \
skyrim-cursor-theme "(AUR) Skyrim cursor theme" on
))


# Pulse Audio:
PACKAGES+=($(dialog --stdout --checklist "(Deprecated) Pulse Audio:" 0 0 0 \
pulseaudio "General-purpose sound server" off \
pulseaudio-alsa "For pulseaudio to manage ALSA" off \
pulseaudio-bluetooth "Pulseaudio bluetooth audio support" off \
pulseaudio-jack "Pulseaudio JACK sink, source, dbus" off \
pulseaudio-equalizer "Pulseaudio equalizer" off
))

# Audio Setup:
PACKAGES+=($(dialog --stdout --checklist "Audio/Bluetooth Setup:" 0 0 0 \
pipewire "New audio system" on \
pipewire-pulse "Pulseaudio compatability" on \
pipewire-alsa "ALSA compatability" on \
pipewire-jack "JACK compatability" on \
wireplumber "Session manager for pipewire" on \
pasystray "Tray icon for pulseaudio/pipewire-pulse (not required for DE)" on \
pavucontrol "Graphical pulseaudio/pipewire-pulse control" on \
alsa-utils "ALSA utilities" on \
bluez "Bluetooth protocol stack" on \
bluez-utils "Bluetooth utility" on \
blueman "Bluetooth manager" on
))

# Browsers:
PACKAGES+=($(dialog --stdout --checklist "Browsers:" 0 0 0 \
brave-bin "(AUR) Privacy fork of chromium" on \
firefox "" on
))

# Communication:
PACKAGES+=($(dialog --stdout --checklist "Communication:" 0 0 0 \
discord "" on \
zoom "(AUR)" on
))

# Network/Internet Tools
PACKAGES+=($(dialog --stdout --checklist "Network/Internet Tools:" 0 0 0 \
putty "SSH/Telnet client" on \
qbittorrent "Bittorrent client" on \
syncthing "P2P file sync" on \
tailscale "VPN mesh" on \
openbsd-netcat "Includes nc command" on \
wireshark-qt "GUI network traffic and protocol analyzer" on \
nmap "Network discovery and security" on \
sunshine-bin "(AUR) Remote desktop server" on
))

# Games:
PACKAGES+=($(dialog --stdout --checklist "Games:" 0 0 0 \
steam "" on \
ttf-liberation "Font needed for steam" on \
minecraft-launcher "(AUR)" on \
nbtexplorer-bin "(AUR) Open .nbt files for minecraft" on \
bs-manager-bin "(AUR) Mod manager for beat saber" on
))

# Document/Text Editors:
PACKAGES+=($(dialog --stdout --checklist "Document/Text Editors:" 0 0 0 \
libreoffice-fresh "" on \
vscodium "(AUR) Open source version of VSCode" on \
neovim "Better vim" on \
emacs "Complicated editor" on \
gedit "Graphical text editor" on \
nano "Terminal text editor" on \
))

# Development:
PACKAGES+=($(dialog --stdout --checklist "Development:" 0 0 0 \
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
imlib2 "Image library for C" on \
nasm "x86 Assembler" on \
portaudio "Audio I/O library" on \
nodejs "" on \
ghidra "Software reverse engineering tool" on \
dfu-programmer "Programmer for Atmel Chips with USB Bootloader" on \
stm32cubeide "(AUR) IDE for STM32 microcontrollers" on \
cmake "Cross-platform make system" on
))

# Graphics/Design:
PACKAGES+=($(dialog --stdout --checklist "Graphics/Design:" 0 0 0 \
gimp "Powerful image editor" on \
inkscape "Vector Image editor" on \
blender "3D graphics creation" on \
freecad "Parametric CAD" on \
imagemagick "Image viewing/manipulation" on \
rawtherapee "Raw image processing" on
))

# Audio Editors:
PACKAGES+=($(dialog --stdout --checklist "Audio Editors:" 0 0 0 \
audacity "" on \
sox "Audio manipulation tools" on
))

# Music:
PACKAGES+=($(dialog --stdout --checklist "Music:" 0 0 0 \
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
PACKAGES+=($(dialog --stdout --checklist "Calculators:" 0 0 0 \
qalculate-gtk "GUI and terminal calculator" on \
octave "FOSS matlab" on \
gcc-fortran "Needed for octave" on
))

# Virtual Machines:
PACKAGES+=($(dialog --stdout --checklist "Virtual Machines:" 0 0 0 \
virtualbox "" on \
virtualbox-host-modules-arch "Needed for virtualbox" on \
vmware-workstation "(AUR) Virtual machines" on
))

# Terminals:
PACKAGES+=($(dialog --stdout --checklist "Terminals:" 0 0 0 \
alacritty "" on \
xterm "Basic X terminal" on \
cool-retro-term "Cathode-display terminal" on
))

# File Managers:
PACKAGES+=($(dialog --stdout --checklist "File Managers:" 0 0 0 \
pcmanfm "GTK file manager" on \
lf "Terminal file manager" on \
filezilla "FTP, FTPS, SFTP client" on \
thunar "xfce FM (installed by xfdesktop)" on
))

# Documents:
PACKAGES+=($(dialog --stdout --checklist "Document Viewers/Tools:" 0 0 0 \
atril "Document viewer" on \
zathura "Minimal document viewer" on \
zathura-pdf-mupdf "PDF support for zathura" on \
poppler "PDF rendering library" on \
joplin-appimage "(AUR) Note-taking app" on
))

# Media players:
PACKAGES+=($(dialog --stdout --checklist "Media Players:" 0 0 0 \
feh "Very basic image viewer" on \
gwenview "Plasma image viewer" on \
vlc "Media player" on \
mpv "Video player" on \
mpg123 "Audio player" on
))

# SDR
PACKAGES+=($(dialog --stdout --checklist "SDR:" 0 0 0 \
gqrx "SDR Receiver" on \
sdrpp-git "(AUR) SDR Reciever" on \
multimon-ng "Decode POCSAG pager signals" on \
adsb_deku "Plot ADS-B flight data" on \
dump1090 "(AUR) Decode ADS-B signals" on \
dump1090_rs "Decode ADS-B signals (rust version)" on \
soapyrtlsdr "Needed for soapy SDR driver for RTL-SDR" on \
))

# Other Apps
PACKAGES+=($(dialog --stdout --checklist "Other Apps:" 0 0 0 \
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
fzf "Fuzzy search" on \
openrgb "Control PC RGB lights" on \
obs-studio "Desktop recording and streaming" on \
obs-pipewire-audio-capture-bin "(AUR) For recording desktop audio for OBS" on
))

# Fun stuff:
PACKAGES+=($(dialog --stdout --checklist "Fun stuff:" 0 0 0 \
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
    for item in "${PACKAGES[@]}"; do
        # If item is a package
        if pacman -Qi "$item" &>/dev/null; then
            packagesExpanded+=("$item")
            continue
        fi
        # If item is a group
        mapfile -t groupPackages < <(pacman -Sgq "$item" 2>/dev/null)
        if [ "${#groupPackages[@]}" -gt 0 ]; then
            packagesExpanded+=("${groupPackages[@]}")
        fi
    done

    mapfile -t INSTALLED_PACKAGES < <(pacman -Qeq)
    for item in "${INSTALLED_PACKAGES[@]}"; do
        if printf '%s\0' "${packagesExpanded[@]}" | grep -Fxqz -- "$item"; then
            if [ "$2" = "--show-all" ]; then
                printf '\e[0;32m%s: in script\e[0m\n' "$item"
            fi
        else
            printf '\e[0;31m%s: not in script\e[0m\n' "$item"
        fi
    done

    exit 0
fi

USERNAME="$1"
if ! id "$USERNAME" &>/dev/null; then
    echo "Error: User '$USERNAME' does not exist." >&2
    exit 1
fi

# Separate official packages from AUR packages
REPO_PKGS=()
AUR_PKGS=()
for item in "${PACKAGES[@]}"; do
    if pacman -Si "$item" &>/dev/null || pacman -Sgq "$item" &>/dev/null; then
        REPO_PKGS+=("$item")
    else
        AUR_PKGS+=("$item")
    fi
done

# Ensure build prerequisites are present if any AUR packages were selected
if [ "${#AUR_PKGS[@]}" -gt 0 ]; then
    REPO_PKGS+=(base-devel git)
fi

# Install official packages first
if [ "${#REPO_PKGS[@]}" -gt 0 ]; then
    pacman -S --needed --noconfirm "${REPO_PKGS[@]}"
fi

# Builds a single AUR package manually
build_aur_pkg() {
    local pkg="$1"
    local clone_dir="/home/${USERNAME}/clones"
    sudo -Hu "$USERNAME" mkdir -p "$clone_dir"
    if [ -d "${clone_dir}/${pkg}" ]; then
        sudo -Hu "$USERNAME" git -C "${clone_dir}/${pkg}" pull --ff-only
    else
        sudo -Hu "$USERNAME" git clone "https://aur.archlinux.org/${pkg}.git" "${clone_dir}/${pkg}"
    fi
    (cd "${clone_dir}/${pkg}" && sudo -Hu "$USERNAME" makepkg -si --noconfirm --needed)
}

if [ "${#AUR_PKGS[@]}" -gt 0 ]; then
    # Temporary passwordless sudo that will erase itself after
    TEMP_SUDOERS="/etc/sudoers.d/99-temp-aur-install"
    echo "${USERNAME} ALL=(ALL) NOPASSWD: ALL" > "$TEMP_SUDOERS"
    chmod 440 "$TEMP_SUDOERS"
    trap 'rm -f "$TEMP_SUDOERS"' EXIT

    # Bootstrap paru-bin first if selected and paru is not yet installed
    REMAINING_AUR_PKGS=()
    for pkg in "${AUR_PKGS[@]}"; do
        if [ "$pkg" = "paru-bin" ] && ! command -v paru &>/dev/null; then
            build_aur_pkg "paru-bin"
        else
            REMAINING_AUR_PKGS+=("$pkg")
        fi
    done

    # If paru was installed, batch install with that. Otherwise install the rest manually
    if [ "${#REMAINING_AUR_PKGS[@]}" -gt 0 ]; then
        if command -v paru &>/dev/null; then
            sudo -Hu "$USERNAME" paru -S --needed --noconfirm --skipreview "${REMAINING_AUR_PKGS[@]}"
        else
            for pkg in "${REMAINING_AUR_PKGS[@]}"; do
                build_aur_pkg "$pkg"
            done
        fi
    fi
fi

# Enable services for selected packages (avoid --now so this works in arch-chroot)
for item in "${PACKAGES[@]}"; do
    case "$item" in
        sddm)
            systemctl enable sddm.service ;;
        bluez)
            systemctl enable bluetooth.service ;;
    esac
done

# Changing brightness for devices with brightness setting
# TODO: Move this to inside_system.sh
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/backlight.rules
ACTION=="add", SUBSYSTEM=="backlight", RUN+="/usr/bin/chgrp video /sys/class/backlight/%k/brightness"
ACTION=="add", SUBSYSTEM=="backlight", RUN+="/usr/bin/chmod g+w /sys/class/backlight/%k/brightness"
EOF

exit 0
