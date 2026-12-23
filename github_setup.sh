#!/bin/bash
set -euo pipefail

read -rp "Enter your email: " EMAIL

ssh-keygen -t ed25519 -C "$EMAIL"

echo ""
echo "Now create a new SSH key on GitHub and copy the public key below (~/.ssh/id_ed25519.pub):"
echo ""
cat "$HOME/.ssh/id_ed25519.pub"
