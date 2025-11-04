#!/bin/bash

export SLEEP_TIME="5"
export TELEPORT_VERSION="v6.2.7"

# Install wget, unzip, and other tools
sudo apt update
sudo apt install wget unzip curl git-core gnupg software-properties-common apt-transport-https -y
sleep ${SLEEP_TIME}

# Install idea
sudo snap install intellij-idea-community --classic
sleep ${SLEEP_TIME}

# Install pycharm
sudo snap install pycharm-community --classic

# Install vs-code
sudo apt-get install wget gpg
wget -qO- https://packages.microsoft.com/keys/microsoft.asc | gpg --dearmor > packages.microsoft.gpg
sudo install -D -o root -g root -m 644 packages.microsoft.gpg /etc/apt/keyrings/packages.microsoft.gpg
echo "deb [arch=amd64,arm64,armhf signed-by=/etc/apt/keyrings/packages.microsoft.gpg] https://packages.microsoft.com/repos/code stable main" |sudo tee /etc/apt/sources.list.d/vscode.list > /dev/null
rm -f packages.microsoft.gpg
sudo apt install apt-transport-https
sudo apt update
sudo apt install code # or code-insiders
sleep ${SLEEP_TIME}

# Install terraform
wget "https://releases.hashicorp.com/terraform/1.11.2/terraform_1.11.2_linux_amd64.zip"
unzip terraform_1.11.2_linux_amd64.zip
sudo mv terraform /usr/local/bin/
sleep ${SLEEP_TIME}

# Install teleport client
#TELEPORT- https://goteleport.com/docs/installation/#one-line-installation-script
TELEPORT_EDITION="cloud"
TELEPORT_DOMAIN=chargepoint.teleport.sh
TELEPORT_VERSION="$(curl https://$TELEPORT_DOMAIN/v1/webapi/automaticupgrades/channel/stable/cloud/version | sed 's/v//')"
curl https://cdn.teleport.dev/install-v17.2.1.sh | bash -s ${TELEPORT_VERSION?} ${TELEPORT_EDITION?}

# Install postgresql-client maven midnight commander lynx
sudo apt install postgresql-client maven mc -y
sudo apt install dirmngr gnupg ca-certificates -y
sleep ${SLEEP_TIME}

# Install docker and docker-compose
sudo apt install docker.io -y
LATEST_VERSION=$(curl -s https://api.github.com/repos/docker/compose/releases/latest | jq -r .tag_name)
sudo curl -L "https://github.com/docker/compose/releases/download/${LATEST_VERSION}/docker-compose-$(uname -s)-$(uname -m)" -o /usr/local/bin/docker-compose
sudo chmod +x /usr/local/bin/docker-compose
sleep ${SLEEP_TIME}

# Install dbbeaver
sudo apt install flatpak -y
sudo flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo
sudo flatpak install flathub io.dbeaver.DBeaverCommunity -y
sleep ${SLEEP_TIME}

# Install kubectl
curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl"
sudo chmod +x kubectl
sudo mv kubectl /usr/local/bin
sleep ${SLEEP_TIME}

# Install terminator
sudo apt install terminator -y
sleep ${SLEEP_TIME}

#mysql-client
sudo apt install mysql-client -y
sleep ${SLEEP_TIME}

#psql and pg_dump
sudo apt install -y postgresql-client
sleep ${SLEEP_TIME}

#lynx
sudo apt install -y lynx
sleep ${SLEEP_TIME}

#wine
sudo dpkg --add-architecture i386
sudo mkdir -pm755 /etc/apt/keyrings
sudo wget -O /etc/apt/keyrings/winehq-archive.key https://dl.winehq.org/wine-builds/winehq.key
sudo wget -NP /etc/apt/sources.list.d/ https://dl.winehq.org/wine-builds/ubuntu/dists/jammy/winehq-jammy.sources
sudo apt update
sudo apt install --install-recommends winehq-stable -y
wine --version
sleep ${SLEEP_TIME}

#mysql workbench
sudo snap install mysql-workbench-community
sleep ${SLEEP_TIME}

#pg_admin
curl -fsS https://www.pgadmin.org/static/packages_pgadmin_org.pub | sudo gpg --dearmor -o /usr/share/keyrings/packages-pgadmin-org.gpg
sudo sh -c 'echo "deb [signed-by=/usr/share/keyrings/packages-pgadmin-org.gpg] https://ftp.postgresql.org/pub/pgadmin/pgadmin4/apt/$(lsb_release -cs) pgadmin4 main" > /etc/apt/sources.list.d/pgadmin4.list && apt update'
sudo apt install pgadmin4 -y
sleep ${SLEEP_TIME}

#tfswitch
curl -L https://raw.githubusercontent.com/warrensbox/terraform-switcher/master/install.sh | bash -s -- -b $HOME/.local/bin 1.1.1
if ! grep -q "$HOME/.local/bin" ~/.bashrc; then
    echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc
    echo "Added $HOME/.local/bin to PATH in ~/.bashrc"
fi
source ~/.bashrc
sleep ${SLEEP_TIME}

#Install Chrome
wget -q https://dl.google.com/linux/direct/google-chrome-stable_current_amd64.deb
sudo dpkg -i google-chrome-stable_current_amd64.deb
sleep ${SLEEP_TIME}

#pritunel-client
echo "deb http://repo.pritunl.com/stable/apt $(lsb_release -sc) main" | sudo tee /etc/apt/sources.list.d/pritunl.list
sudo apt install -y gnupg
sudo apt-key adv --keyserver hkp://keyserver.ubuntu.com --recv-keys 7568D9BB55FF9E5287D586017AE645C0CF8E292A
sudo apt update
sudo apt install -y pritunl-client-electron
sleep ${SLEEP_TIME}

#sublime
sudo apt install snapd
sudo snap install sublime-text --classic
subl --version
sleep ${SLEEP_TIME}

#slack
sudo snap install slack
sleep ${SLEEP_TIME}

#teams
sudo mkdir -p /etc/apt/keyrings
sudo wget -qO /etc/apt/keyrings/teams-for-linux.asc https://repo.teamsforlinux.de/teams-for-linux.asc
echo "deb [signed-by=/etc/apt/keyrings/teams-for-linux.asc arch=$(dpkg --print-architecture)] https://repo.teamsforlinux.de/debian/ stable main" | sudo tee /etc/apt/sources.list.d/teams-for-linux-packages.list
sudo apt update
sudo apt install teams-for-linux
sleep ${SLEEP_TIME}

#outlook
sudo snap install outlook-for-linux --edge
sleep ${SLEEP_TIME}

#Docker Desktop
sudo apt-get update
sudo apt-get install ca-certificates curl
sudo install -m 0755 -d /etc/apt/keyrings
sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.asc
echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/ubuntu \
  $(. /etc/os-release && echo "${UBUNTU_CODENAME:-$VERSION_CODENAME}") stable" | \
  sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
sudo apt-get update
sudo apt-get install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin -y
sleep ${SLEEP_TIME}

#Stoplight Studio
wget https://github.com/stoplightio/studio/releases/download/v2.10.0-stable.9587.git-0533c10/stoplight-studio-linux-x86_64.AppImage
chmod +x stoplight-studio-linux-x86_64.AppImage
#./stoplight-studio-linux-x86_64.AppImage &
sleep ${SLEEP_TIME}

#Insomnia
sudo snap install insomnia
sleep ${SLEEP_TIME}

#PHP
sudo apt update
sudo apt install software-properties-common apt-transport-https ca-certificates lsb-release
sudo add-apt-repository -y ppa:ondrej/php
sudo apt update
sudo apt install php8.3
php --version
sleep ${SLEEP_TIME}

#Python
sudo apt install python3 -y
sleep ${SLEEP_TIME}

#Java
sudo apt install default-jre
sleep ${SLEEP_TIME}

#Kotlin
curl -s https://get.sdkman.io | bash
sdk install kotlin -y
sleep ${SLEEP_TIME}

#Golang
sudo apt update -y && sudo apt upgrade -y
sudo apt install golang-go -y
sleep ${SLEEP_TIME}

#NodeJS
sudo snap install node --classic
#node -v and npm -v
sleep ${SLEEP_TIME}

#openjdk
sudo apt install default-jdk -y
sleep ${SLEEP_TIME}

#openssl
sudo apt install openssl -y
sleep ${SLEEP_TIME}

#awscli
curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip"
unzip awscliv2.zip
sudo ./aws/install
sleep ${SLEEP_TIME}

#Android Studio
sudo snap install android-studio --classic
sleep ${SLEEP_TIME}

#Charles Proxy
wget -qO- https://www.charlesproxy.com/packages/apt/charles-repo.asc | sudo tee /etc/apt/keyrings/charles-repo.asc
sudo sh -c 'echo deb [signed-by=/etc/apt/keyrings/charles-repo.asc] https://www.charlesproxy.com/packages/apt/ charles-proxy main > /etc/apt/sources.list.d/charles.list'
sudo apt-get update && sudo apt-get install charles-proxy5 -y