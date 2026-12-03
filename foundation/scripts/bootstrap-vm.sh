#!/bin/bash

# Script Name: bootstrap-vm.sh
# Purpose: To installs the following base tools on the VM
#               1. OS updates
#               2. Git
#               3. Python
#               4. Ansible
#               5. Docker Engine

set -euo pipefail

# Doing the pre checks
if [[ $EUID -ne 0 ]]; then
    echo "Error: The current user is not a root user"
    exit 1
fi

LOG_FILE="/var/log/bootstrap-vm.log"

# Capture all output into the log file
exec > >(tee -a "$LOG_FILE") 2>&1
log() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $*"
}

log "Info: Bootstrap started"
source /etc/os-release
if [[ ! "$ID" =~ ^(rocky|rhel)$ ]] || [[ "${VERSION_ID%%.*}" != "9" ]]; then
    log "Error: This script will only applicable for RHEL 9 or Rocky Linux 9. Not for ${ID} ${VERSION_ID}"
    exit 1
fi

# OS update
log "Info: Updating OS packages"
dnf -y update

# Git, Python, Ansible install
log "Info: Installing Git, Python, Ansible packages"
dnf -y install git python3 python3-pip ansible-core dnf-plugins-core

# Docker engine install
log "Info: Installing Docker engine"
if [[ ! -f /etc/yum.repos.d/docker-ce.repo ]]; then
  dnf config-manager --add-repo https://download.docker.com/linux/centos/docker-ce.repo
else
  log "Docker repo already present, skipping"
fi
dnf -y install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
systemctl enable --now docker

# Capture the packages versions
log "Info: $(git --version) | $(python3 --version) | $(ansible --version | head -n 1) | $(docker --version) | docker service: $(systemctl is-active docker)"

log "Info: Bootstrap completed"
