#!/usr/bin/env bash
set -euo pipefail

apt-get update
apt-get install -y \
    iftop \
    iperf3 \
    iproute2 \
    iputils-ping \
    traceroute
