# Modular Docker Build

This directory provides a modular Docker build based on install scripts.
The main file is `Dockerfile`, and optional feature groups are controlled by
build args.

## Files

- `Dockerfile`: Main image definition.
  - Installs default base packages (including `rclone`).
  - Installs `nvitop` in system Python.
  - Runs optional feature scripts based on build args.
  - Supports custom base image via `BASE_IMAGE` (default: `ubuntu:22.04`).
- `install/install-nvim-lazyvim.sh`:
  - Installs Neovim from `neovim/neovim-releases` deb.
  - Installs LazyVim starter config and `lazy.nvim`.
- `install/install-ssh.sh`:
  - Installs and configures OpenSSH server.
  - Enables root login with empty password (local testing only).
- `install/install-conda.sh`:
  - Installs Miniconda to `/opt/conda`.
  - Configures conda and cleans cache.
- `install/install-net-diag.sh`:
  - Installs network diagnostics tools:
    - `iftop`
    - `iperf3`
    - `ping` (`iputils-ping`)
    - `ip`/`ip addr` (`iproute2`)
    - `traceroute`
- `install/install-nvm-node-codex.sh`:
  - Installs `nvm`.
  - Installs Node.js 20 via `nvm`.
  - Installs `@openai/codex` globally via `npm`.
- `pre-install-head`: Legacy alias with the same logic as `Dockerfile`.

## Build

Base only:

```bash
docker build -t dev-base .
```

Base + nvim + lazyvim:

```bash
docker build \
  --build-arg INSTALL_NVIM_LAZYVIM=true \
  -t dev-nvim .
```

Base + ssh:

```bash
docker build \
  --build-arg INSTALL_SSH=true \
  -t dev-ssh .
```

Base + conda:

```bash
docker build \
  --build-arg INSTALL_CONDA=true \
  -t dev-conda .
```

Base + network diagnostics:

```bash
docker build \
  --build-arg INSTALL_NET_DIAG=true \
  -t dev-net .
```

Base + nvm + Node.js 20 + Codex:

```bash
docker build \
  --build-arg INSTALL_NVM_NODE_CODEX=true \
  -t dev-node-codex .
```

All optional groups:

```bash
docker build \
  --build-arg INSTALL_NVIM_LAZYVIM=true \
  --build-arg INSTALL_SSH=true \
  --build-arg INSTALL_CONDA=true \
  --build-arg INSTALL_NET_DIAG=true \
  --build-arg INSTALL_NVM_NODE_CODEX=true \
  -t dev-all .
```

Use a different base image:

```bash
docker build \
  --build-arg BASE_IMAGE=ubuntu:22.04 \
  -t dev-custom-base .
```

## Run

Default startup command:

```bash
docker run -it --rm dev-base
```

If SSH was enabled, run the container with sshd:

```bash
docker run -d --name dev-ssh -p 127.0.0.1:2222:22 dev-ssh /usr/sbin/sshd -D
ssh root@127.0.0.1 -p 2222
```

When prompted for password, press Enter.

## Security Note

The SSH script enables root login with empty password for local debugging
convenience. Do not expose this container to public or shared networks.
