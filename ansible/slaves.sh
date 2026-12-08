#!/bin/bash

# Install Java and Docker on Jenkins agent nodes

set -euo pipefail

export DEBIAN_FRONTEND=noninteractive

echo "Updating package repositories..."
apt-get update

echo "Installing Java, Docker and Git..."
apt-get install -y openjdk-21-jre docker.io git curl

echo "Starting and enabling Docker..."
systemctl enable --now docker

echo "Configuring Docker access for Jenkins agent user..."
usermod -aG docker ubuntu

echo "Verifying Java installation..."
java -version

echo "Verifying Docker installation..."
docker --version

echo "Verifying Git installation..."
git --version

echo "Checking Docker service status..."
systemctl is-active docker

echo "Jenkins agent dependencies installed successfully."
