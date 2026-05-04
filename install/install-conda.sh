#!/usr/bin/env bash
set -euo pipefail

MINICONDA_URL="${MINICONDA_URL:-https://repo.anaconda.com/miniconda/Miniconda3-latest-Linux-x86_64.sh}"

apt-get update
apt-get install -y curl bzip2 ca-certificates

curl -fsSL "${MINICONDA_URL}" -o /tmp/miniconda.sh
bash /tmp/miniconda.sh -b -p /opt/conda
rm -f /tmp/miniconda.sh

/opt/conda/bin/conda config --system --set auto_update_conda false
/opt/conda/bin/conda config --system --set show_channel_urls true
/opt/conda/bin/conda clean -afy
