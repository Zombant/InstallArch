#!/bin/bash
set -euo pipefail

read -rp "Enter URL to the github repo: " REPO
git clone --bare "$REPO" "$HOME/configs"

config() {
    /usr/bin/git --git-dir="$HOME/configs/" --work-tree="$HOME" "$@"
}

if ! checkout_err=$(config checkout 2>&1); then
    echo "Backing up conflicting dotfiles to $HOME/.config-backup..."
    mkdir -p "$HOME/.config-backup"
    printf '%s\n' "$checkout_err" | sed -n 's/^[[:space:]]\+//p' | while IFS= read -r file; do
        if [ -e "$HOME/$file" ]; then
            mkdir -p "$HOME/.config-backup/$(dirname "$file")"
            mv "$HOME/$file" "$HOME/.config-backup/$file"
        fi
    done
    config checkout
fi

config config --local status.showUntrackedFiles no
