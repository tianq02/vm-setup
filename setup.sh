#!/usr/bin/env bash
cp wstunnel /bin
mkdir -p ~/.ssh
cat .ssh/config >> ~/.ssh/config
cat .ssh/authorized_keys >> ~/.ssh/authorized_keys
cat .gitconfig >> ~/.gitconfig

