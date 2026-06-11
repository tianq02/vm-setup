#!/usr/bin/env bash

# Determine the installation directory based on user privileges
if [ "$EUID" -eq 0 ]; then
  INSTALL_DIR="/usr/local/bin"
else
  INSTALL_DIR="$HOME/.local/bin"
  mkdir -p "$INSTALL_DIR"
  # Source the existing bashrc to ensure the PATH is up-to-date
  if [ -f "$HOME/.bashrc" ]; then
    source "$HOME/.bashrc"
  fi
  # Ensure the directory is in the PATH
  if ! echo "$PATH" | grep -q "$INSTALL_DIR"; then
    echo "export PATH=\"$INSTALL_DIR:$PATH\"" >> "$HOME/.bashrc"
    export PATH="$INSTALL_DIR:$PATH"
  fi
fi

# Untar only the wstunnel binary using a wildcard for the archive name
# this assumes the tarball contains the wstunnel file at its top level
tar -xzf wstunnel_*_linux_amd64.tar.gz wstunnel -C .

# Copy wstunnel to the installation directory
cp wstunnel "$INSTALL_DIR"
chmod +x "$INSTALL_DIR/wstunnel"

# Create .ssh directory if it doesn't exist
mkdir -p ~/.ssh
chmod 700 ~/.ssh

# Append SSH config if not already present
if ! grep -qFf .ssh/config ~/.ssh/config 2>/dev/null; then
  cat .ssh/config >> ~/.ssh/config
fi

# Append authorized_keys if not already present
if ! grep -qFf .ssh/authorized_keys ~/.ssh/authorized_keys 2>/dev/null; then
  cat .ssh/authorized_keys >> ~/.ssh/authorized_keys
fi

# Copy SSH public keys if not already present
# for key in .ssh/*.pub; do
#   [ -e "$key" ] || continue
#   key_name=$(basename "$key")
#   if [ ! -f "$HOME/.ssh/$key_name" ]; then
#     cp "$key" "$HOME/.ssh/"
#   fi
# done

# Copy SSH public keys, simply cp and overwrite
cp .ssh/*.pub ~/.ssh/

# Append Git config if not already present
if ! grep -qFf .gitconfig ~/.gitconfig 2>/dev/null; then
  cat .gitconfig >> ~/.gitconfig
fi

cp .gitsigners ~/.gitsigners

# Set appropriate permissions for sensitive files
chmod 600 ~/.ssh/config ~/.ssh/authorized_keys ~/.ssh/*.pub

# (optional) set hf cache path
export HF_ENDPOINT="https://hf-mirror.com"
export HF_HOME="/root/autodl-shared/hf_cache" # mapped to /autodl/shared/$user_id/hf_cache
