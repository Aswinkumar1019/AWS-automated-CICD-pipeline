#!/bin/bash

# Install Java and Jenkins on the controller node
set -euo pipefail

export DEBIAN_FRONTEND=noninteractive

echo "Updating package repositories..."
apt-get update

echo "Installing Java and required packages..."
apt-get install -y openjdk-21-jre fontconfig wget ca-certificates git

echo "Adding Jenkins repository signing key..."
mkdir -p /etc/apt/keyrings

wget -O /etc/apt/keyrings/jenkins-keyring.asc \
https://pkg.jenkins.io/debian-stable/jenkins.io-2026.key

echo "Adding Jenkins repository..."
echo "deb [signed-by=/etc/apt/keyrings/jenkins-keyring.asc] https://pkg.jenkins.io/debian-stable binary/" \
> /etc/apt/sources.list.d/jenkins.list

echo "Installing Jenkins..."
apt-get update
apt-get install -y jenkins

echo "Starting and enabling Jenkins..."
systemctl enable --now jenkins

echo "Verifying Java installation..."
java -version

echo "Verifying Jenkins installation..."
jenkins --version

echo "Checking Jenkins service status..."
systemctl is-active jenkins

echo "Java and Jenkins installation completed successfully."
