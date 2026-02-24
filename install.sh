TMP_DIR="/opt/ash-panel"

echo "Downloading Ash Panel..."

sudo mkdir -p $TMP_DIR
cd /opt

sudo curl -L https://github.com/digitalashgrow/ash-panel/archive/refs/heads/main.zip -o ash-panel.zip

sudo apt install unzip -y
sudo unzip ash-panel.zip
sudo mv ash-panel-main/* ash-panel/
