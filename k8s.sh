#!/bin/bash

# -----------------------------------
#  This script will install MicroK8S 
#      on an Ubuntu 
#
#  ./setup-microk8s.sh
#
# Author : Kien Le
# Copyright : @2023
#
# -----------------------------------
set -e

sudo ln -sf /usr/share/zoneinfo/Asia/Ho_Chi_Minh /etc/localtime
echo "Install needed"
sudo apt install snapd -y
sudo snap version
sudo snap install --channel=1.32/stable microk8s --classic
cat >> ~/.bash_aliases <<EOF 
alias k="microk8s kubectl"
alias helm="microk8s helm3"
EOF
sudo microk8s enable dns rbac hostpath-storage metrics-server
sudo microk8s kubectl cluster-info
sudo microk8s config
exec $SHELL
