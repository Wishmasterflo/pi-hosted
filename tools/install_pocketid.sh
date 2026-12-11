#!/bin/bash

function error {
  echo -e "\\e[91m$1\\e[39m"
  exit 1
}

echo "Creating directories..."
sudo mkdir -p /portainer/Config/pocketid || error "Failed to create certs directory!"
sudo mkdir -p /portainer/Config/pocketid/cache || error "Failed to create certs directory!"
sudo mkdir -p /portainer/Config/pocketid/data || error "Failed to create certs directory!"

echo "Setting permissions..."
sudo chown -R 1000:1000 /portainer/Config/pocketid
sudo chown -R 1000:1000 /portainer/Config/pocketid/cache
sudo chown -R 65532:65532 /portainer/Config/pocketid/data
echo " "
echo "Done! You can go ahead and install PocketID from the app template now."
