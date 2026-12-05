#!/bin/bash

set -e

echo "========================================="
echo " DevOps Tools Installation Started"
echo "========================================="

# Update Ubuntu
sudo apt update -y
sudo apt upgrade -y

# Prerequisites
sudo apt install -y \
    curl \
    wget \
    unzip \
    git \
    jq \
    ca-certificates \
    gnupg \
    lsb-release \
    apt-transport-https \
    software-properties-common

#########################################
# Docker
#########################################

echo "Installing Docker..."

sudo apt install -y docker.io

sudo systemctl enable docker
sudo systemctl start docker

sudo usermod -aG docker $USER

#########################################
# kubectl
#########################################

echo "Installing kubectl..."

curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl"

chmod +x kubectl

sudo mv kubectl /usr/local/bin/

#########################################
# Terraform
#########################################

echo "Installing Terraform..."

wget -O- https://apt.releases.hashicorp.com/gpg | \
gpg --dearmor | \
sudo tee /usr/share/keyrings/hashicorp-archive-keyring.gpg > /dev/null

echo "deb [signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com $(lsb_release -cs) main" | \
sudo tee /etc/apt/sources.list.d/hashicorp.list

sudo apt update -y

sudo apt install -y terraform

#########################################
# Verification
#########################################

echo ""
echo "========================================="
echo " Installed Versions"
echo "========================================="

docker --version || true

kubectl version --client || true

terraform version || true

echo ""
echo "========================================="
echo " Installation Completed Successfully"
echo "========================================="
echo ""
echo "NOTE:"
echo "Logout and login again for Docker group"
echo "or run:"
echo "newgrp docker"
echo ""
