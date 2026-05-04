# Docker Development Image

This repository contains a Dockerfile-style file named `pre-install-head`.
It builds an Ubuntu 22.04 based development image with common terminal tools,
Neovim, LazyVim, `nvitop`, and an SSH server.

The image is intended for local development and debugging. It configures apt
and pip to use the Tsinghua University mirrors, installs Neovim from the
official `neovim/neovim-releases` deb package, and preloads the LazyVim starter
configuration.

SSH is configured to allow root login with an empty password so the container
can be accessed quickly during local testing. This is insecure outside an
isolated local environment. Do not expose the SSH port to public or shared
networks without replacing this with key-based authentication or a strong
password.

Build the image:

```bash
docker build -f pre-install-head -t pre-install-head:test .
```

Run it with SSH exposed on localhost:

```bash
docker run -d --name pre-install-head -p 127.0.0.1:2222:22 pre-install-head:test
ssh root@127.0.0.1 -p 2222
```

When prompted for a password, press Enter.
