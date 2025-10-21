#!/usr/bin/env bash
set -euo pipefail
sudo mkdir -p /etc/ssl/private /etc/ssl/certs
sudo openssl req -x509 -nodes -days 365 -newkey rsa:2048 \
  -keyout /etc/ssl/private/selfsigned.key \
  -out /etc/ssl/certs/selfsigned.crt \  -subj "/C=US/ST=Texas/L=Denton/O=HassanLab/OU=Dev/CN=localhost"
echo "Self-signed certificate generated."
