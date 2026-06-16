#!/bin/bash
set -e
echo "[*] System Provisioning Started..."
sudo apt-get update -y
sudo DEBIAN_FRONTEND=noninteractive apt-get install -y nginx ufw curl git

OPERATIONAL_USER="infra_admin"
if id "$OPERATIONAL_USER" &>/dev/null; then
    echo "[*] User '$OPERATIONAL_USER' already exists."
else
    sudo useradd -m -s /bin/bash "$OPERATIONAL_USER"
    echo "$OPERATIONAL_USER ALL=(ALL) NOPASSWD:ALL" | sudo tee "/etc/sudoers.d/$OPERATIONAL_USER" > /dev/null
fi

sudo timedatectl set-timezone UTC
sudo mkdir -p /etc/infra-demo /var/log/infra-demo

sudo tee /etc/infra-demo/infra-demo.env > /dev/null << 'INNER_EOF'
PORT=80
LOG_PATH=/var/log/infra-demo/service.log
ENV=production
INNER_EOF

sudo systemctl stop nginx || true
sudo systemctl disable nginx || true

sudo tee /etc/systemd/system/infra-demo.service > /dev/null << 'INNER_EOF'
[Unit]
Description=Infrastructure Demo Web Service
After=network.target

[Service]
Type=simple
EnvironmentFile=/etc/infra-demo/infra-demo.env
ExecStart=/usr/sbin/nginx -g 'daemon off;'
Restart=always

[Install]
WantedBy=multi-user.target
INNER_EOF

sudo systemctl daemon-reload
sudo systemctl enable infra-demo
sudo systemctl restart infra-demo

sudo ufw default deny incoming
sudo ufw default allow outgoing
sudo ufw allow 22/tcp
sudo ufw allow 80/tcp
sudo ufw --force enable

sudo chmod 600 /etc/infra-demo/infra-demo.env
sudo chown -R root:root /etc/infra-demo
echo "[*] Provisioning Complete."
