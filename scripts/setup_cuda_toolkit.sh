#!/bin/bash
# CUDA Toolkit 12.4 のインストールスクリプト (Ubuntu 22.04 / WSL2)
# sudo権限が必要です
# 使い方: sudo bash setup_cuda_toolkit.sh

set -e

echo "=== CUDA Toolkit 12.4 インストール ==="

# NVIDIA CUDA リポジトリの追加
wget https://developer.download.nvidia.com/compute/cuda/repos/wsl-ubuntu/x86_64/cuda-wsl-ubuntu.pin
mv cuda-wsl-ubuntu.pin /etc/apt/preferences.d/cuda-repository-pin-600
wget https://developer.download.nvidia.com/compute/cuda/12.4.1/local_installers/cuda-repo-wsl-ubuntu-12-4-local_12.4.1-1_amd64.deb
dpkg -i cuda-repo-wsl-ubuntu-12-4-local_12.4.1-1_amd64.deb
cp /var/cuda-repo-wsl-ubuntu-12-4-local/cuda-*-keyring.gpg /usr/share/keyrings/
apt-get update
apt-get -y install cuda-toolkit-12-4

echo ""
echo "=== インストール完了 ==="
echo "以下を ~/.bashrc に追加してください:"
echo '  export PATH=/usr/local/cuda-12.4/bin:$PATH'
echo '  export LD_LIBRARY_PATH=/usr/local/cuda-12.4/lib64:$LD_LIBRARY_PATH'
