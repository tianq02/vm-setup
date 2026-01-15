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

# Append Git config if not already present
if ! grep -qFf .gitconfig ~/.gitconfig 2>/dev/null; then
  cat .gitconfig >> ~/.gitconfig
fi

# Set appropriate permissions for sensitive files
chmod 600 ~/.ssh/config ~/.ssh/authorized_keys

