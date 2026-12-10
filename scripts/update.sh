#!/bin/bash
cd /home/pi/plantsOS
echo "--- saving persisted voice"
cp pd/persist/voice.txt /tmp/voice.txt.bak 2>/dev/null
echo "--- clearing changes"
git restore .
echo "--- pulling from git"
git pull
echo "--- restoring persisted voice"
cp /tmp/voice.txt.bak pd/persist/voice.txt 2>/dev/null
echo "--- updating submodules"
git submodule update --init --recursive
echo "--- setting permissions to allow PD write access"
chown -R pi ./
cd scripts
echo "--- copying rc.local"
sudo cp ./rc.local /etc/
echo "--- rebooting in 5 seconds..."
sleep 5
systemctl reboot