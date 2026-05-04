#!/usr/bin/env bash
set -euo pipefail

apt-get update
apt-get install -y curl jq git

NVIM_RELEASE_URL="$(curl -fsSL https://api.github.com/repos/neovim/neovim-releases/releases/latest | jq -r '.assets[] | select(.name == "nvim-linux-x86_64.deb") | .browser_download_url')"
test -n "${NVIM_RELEASE_URL}"
curl -fsSL "${NVIM_RELEASE_URL}" -o /tmp/nvim-linux-x86_64.deb
apt-get install -y /tmp/nvim-linux-x86_64.deb
rm -f /tmp/nvim-linux-x86_64.deb

rm -rf /root/.config/nvim
git clone https://github.com/LazyVim/starter /root/.config/nvim
rm -rf /root/.config/nvim/.git

rm -rf /root/.local/share/nvim/lazy/lazy.nvim
mkdir -p /root/.local/share/nvim/lazy
git clone --filter=blob:none --branch=stable https://github.com/folke/lazy.nvim.git /root/.local/share/nvim/lazy/lazy.nvim
