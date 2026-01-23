#!/bin/bash

# Exit immediately if a command exits with a non-zero status
set -e

# NOTE: Make sure git proxy is set and pip is not using proxy before running
# Example: 
#[http]
#    proxy = socks5://127.0.0.1:7890
#[https]
#    proxy = socks5://127.0.0.1:7890

echo "Initializing Conda..."
conda init bash

# To use 'conda activate' in a script, we must source the conda profile
# This path is standard for Miniconda/Anaconda; adjust if yours is different.
CONDA_PATH=$(conda info --base)
source "$CONDA_PATH/etc/profile.d/conda.sh"

echo "Creating conda environment 'sf' with Python 3.10..."
conda create -n sf python=3.10 -y

echo "Activating environment 'sf'..."
conda activate sf

echo "Installing sfl from GitHub..."
pip install "sfl @ git+https://github.com/secretflow/sfl.git@2a8fbc20b1f0b79831db97816a32bad343d664fa"

echo "Setup complete!"
