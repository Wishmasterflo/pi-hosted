# Pi-Hosted Portainer/Dockhand Template V3

This repository is a collection of tutorials for hosting a variety of server applications using Docker or Podman and [Portainer](https://github.com/portainer/portainer) or [Dockhand](https://dockhand.pro) on the Raspberry Pi or any other 64-bit Computer.

### App Template for Portainer
![App Template Image](https://github.com/Wishmasterflo/pi-hosted/blob/master/apptemplate.png?raw=true)

### App Template for Dockhand
![App Template Image](https://github.com/Wishmasterflo/pi-hosted/blob/master/Dockhand_template.png?raw=true)

### Apps List

See the list of apps included in this template [here](https://github.com/Wishmasterflo/pi-hosted/blob/master/docs/AppList.md).

### Installation
As Base you can just install RaspberryPiOS lite (64-bit) and do a system update once to be on the latest PiOS Version.
Then run the script below for Docker or Podman to continue with the installation.
Also it is recommended to get the EEPROM Firmware updated once before going on.
```
sudo rpi-eeprom-update -d -a
sudo rpi-update
```

```
sudo apt update && sudo apt upgrade -y
sudo apt install git
```
Run `install_docker.sh`, to install docker, and add the current user to the docker usergroup.
or
Run `install_podman.sh`, to install Podman.

For Docker:
```
git clone https://github.com/Wishmasterflo/pi-hosted
cd pi-hosted
./install_docker.sh
```
For Podman:
```
git clone https://github.com/Wishmasterflo/pi-hosted
cd pi-hosted
./install_podman.sh
```
You need to reboot/logout for changes to take effect

### Reboot for changes to take effect

```
sudo reboot
```
### Portainer Installation

After a reboot, run `install_portainer_docker.sh`, to install Portainer using Docker or
run `install_portainer_podman.sh`, to install Portainer using Podman. 

For Docker:
```
cd pi-hosted
./install_portainer_docker.sh 
```
For Podman:
```
cd pi-hosted
./install_portainer_podman.sh
```

### To update Portainer using Docker, run this command:
```
cd pi-hosted
./update_portainer_docker.sh
```
### To update Portainer using Podman, run this command:
```
cd pi-hosted
./update_portainer_podman.sh
```

### To reinstall Portainer, run this command:
```
cd pi-hosted
./reinstall_portainer_docker.sh
```
### Dockhand Installation
```
cd pi-hosted
./install_dockand.sh 
```
### Redeploy Dockhand
```
cd pi-hosted
./redeploy_dockhand.sh
```
### Login to Portainer to update the App Template.

Goto https://pi-ip:9443 and create a new Username/password to login.

- Click Settings, in the bottom-left corner, and paste the Portainer v3 json file link from below into the "App Templates" URL field and click on "save application settings"
- Click and connect to your local Docker environment
- Environment-Related - Environments - local. Enter the local IP of your RaspberryPI/Server in the Public IP field

You're done! Now just click App Templates and deploy applications!

### Login to Dockhand to update the App Template.

Goto http://pi-ip:3003 and create a new Username/password to login.

#### Architecture

| Architecture | Tested OS's | URL |
| ------------ | ----------- | --- |
| Arm64/Amd64 | Pi OS, Ubuntu, Debian | https://raw.githubusercontent.com/Wishmasterflo/pi-hosted/master/template/portainer-v3.json|

