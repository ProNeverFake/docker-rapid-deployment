#!/usr/bin/env bash
set -euo pipefail

apt-get update
apt-get install -y openssh-server

mkdir -p /var/run/sshd
passwd -d root

sed -i 's/^#\?PermitRootLogin .*/PermitRootLogin yes/' /etc/ssh/sshd_config
sed -i 's/^#\?PasswordAuthentication .*/PasswordAuthentication yes/' /etc/ssh/sshd_config
sed -i 's/^#\?PermitEmptyPasswords .*/PermitEmptyPasswords yes/' /etc/ssh/sshd_config

if ! grep -q '^PermitRootLogin yes$' /etc/ssh/sshd_config; then
    echo 'PermitRootLogin yes' >> /etc/ssh/sshd_config
fi
if ! grep -q '^PasswordAuthentication yes$' /etc/ssh/sshd_config; then
    echo 'PasswordAuthentication yes' >> /etc/ssh/sshd_config
fi
if ! grep -q '^PermitEmptyPasswords yes$' /etc/ssh/sshd_config; then
    echo 'PermitEmptyPasswords yes' >> /etc/ssh/sshd_config
fi
