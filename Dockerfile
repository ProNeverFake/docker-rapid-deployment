# Main Dockerfile with optional feature groups driven by install scripts.
ARG BASE_IMAGE=ubuntu:22.04
FROM ${BASE_IMAGE}

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ARG INSTALL_NVIM_LAZYVIM=false
ARG INSTALL_SSH=false
ARG INSTALL_CONDA=false
ARG INSTALL_NET_DIAG=false
ARG INSTALL_NVM_NODE_CODEX=false

# Switch apt sources to the Tsinghua University mirror first.
RUN cp /etc/apt/sources.list /etc/apt/sources.list.bak && \
    sed -i 's#http://archive.ubuntu.com#http://mirrors.tuna.tsinghua.edu.cn#g' /etc/apt/sources.list && \
    sed -i 's#http://security.ubuntu.com#http://mirrors.tuna.tsinghua.edu.cn#g' /etc/apt/sources.list

# Configure pip to use the Tsinghua University mirror.
RUN mkdir -p /root/.pip && \
    printf '%s\n' '[global]' 'index-url = https://pypi.tuna.tsinghua.edu.cn/simple' > /root/.pip/pip.conf

# Install default base packages.
RUN apt-get update && apt-get upgrade -y && \
    apt-get install -y \
    ca-certificates \
    curl \
    vim \
    git \
    tmux \
    btop \
    rclone \
    wget \
    jq \
    software-properties-common \
    lrzsz \
    dpkg \
    python3-pip \
    bzip2

# Install nvitop into the system Python environment.
RUN python3 -m pip install --no-cache-dir nvitop

COPY install/*.sh /opt/install/
RUN chmod +x /opt/install/*.sh

RUN if [ "${INSTALL_NVIM_LAZYVIM}" = "true" ]; then /opt/install/install-nvim-lazyvim.sh; fi
RUN if [ "${INSTALL_SSH}" = "true" ]; then /opt/install/install-ssh.sh; fi
RUN if [ "${INSTALL_CONDA}" = "true" ]; then /opt/install/install-conda.sh; fi
RUN if [ "${INSTALL_NET_DIAG}" = "true" ]; then /opt/install/install-net-diag.sh; fi
RUN if [ "${INSTALL_NVM_NODE_CODEX}" = "true" ]; then /opt/install/install-nvm-node-codex.sh; fi

ENV PATH="/opt/conda/bin:${PATH}"

RUN apt-get clean && rm -rf /var/lib/apt/lists/*

CMD [ "bash" ]
