#!/usr/bin/env bash
set -euo pipefail

apt-get update
apt-get install -y xz-utils

export NVM_DIR="/root/.nvm"
curl -fsSL https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.3/install.sh | bash

# shellcheck disable=SC1091
source "${NVM_DIR}/nvm.sh"
nvm install 20
nvm alias default 20
nvm use default

npm install -g @openai/codex

NODE_VERSION="$(nvm version default)"
NODE_BIN_DIR="${NVM_DIR}/versions/node/${NODE_VERSION}/bin"

ln -sf "${NODE_BIN_DIR}/node" /usr/local/bin/node
ln -sf "${NODE_BIN_DIR}/npm" /usr/local/bin/npm
ln -sf "${NODE_BIN_DIR}/npx" /usr/local/bin/npx
ln -sf "${NODE_BIN_DIR}/codex" /usr/local/bin/codex

if ! grep -q 'NVM_DIR="/root/.nvm"' /root/.bashrc; then
    printf '\nexport NVM_DIR="/root/.nvm"\n[ -s "$NVM_DIR/nvm.sh" ] && . "$NVM_DIR/nvm.sh"\n' >> /root/.bashrc
fi

