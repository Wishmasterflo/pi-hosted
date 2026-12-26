#!/bin/bash

function error {
  echo -e "\\e[91m$1\\e[39m"
  exit 1
}

function check_internet() {
  printf "Checking if you are online..."
  wget -q --spider http://github.com
  if [ $? -eq 0 ]; then
    echo "Online. Continuing."
  else
    error "Offline. Go connect to the internet then run the script again."
  fi
}

check_internet

docker stop dockhand 
docker rm dockhand 
sudo docker run -d \
    -p 3003:3000 \
    --name=dockhand \
    --restart=unless-stopped \
    -v /var/run/docker.sock:/var/run/docker.sock \
    -v /portainer/Config/dockhand:/app/data \
    -v /portainer/Backups:/backup \
    -e PUID=1000 \
    -e PGID=1000 \
    fnsys/dockhand:latest
