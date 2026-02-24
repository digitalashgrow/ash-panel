#!/bin/bash
echo "Installing Ash Panel"

sudo apt update
sudo apt install nodejs npm git -y

if [ ! -d "/opt/ash-panel" ]; then
 sudo git clone https://github.com/YOUR-USERNAME/ash-panel.git /opt/ash-panel
fi

cd /opt/ash-panel/backend
npm install
nohup node server.js > /dev/null 2>&1 &

echo "Ash Panel installed"
