#!/usr/bin/env bash
# Idempotent host bootstrap. Installs Docker, kubectl, terraform, ansible.
# Tested on Ubuntu 22.04 / 24.04.

set -euo pipefail

log() { printf '\033[1;34m[bootstrap]\033[0m %s\n' "$*"; }
die() { printf '\033[1;31m[error]\033[0m %s\n' "$*" >&2; exit 1; }

[[ $EUID -eq 0 ]] || die "Run as root (use sudo)."

log "Updating apt index..."
apt-get update -qq

log "Installing common tools..."
apt-get install -y --no-install-recommends \
    curl gnupg ca-certificates lsb-release software-properties-common \
    git vim htop tmux jq unzip

# --- Docker ---
if ! command -v docker &>/dev/null; then
    log "Installing Docker..."
    install -m 0755 -d /etc/apt/keyrings
    curl -fsSL https://download.docker.com/linux/ubuntu/gpg \
        | gpg --dearmor -o /etc/apt/keyrings/docker.gpg
    chmod a+r /etc/apt/keyrings/docker.gpg
    echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] \
        https://download.docker.com/linux/ubuntu $(lsb_release -cs) stable" \
        > /etc/apt/sources.list.d/docker.list
    apt-get update -qq
    apt-get install -y docker-ce docker-ce-cli containerd.io docker-compose-plugin
    systemctl enable --now docker
else
    log "Docker already installed: $(docker --version)"
fi

# --- kubectl ---
if ! command -v kubectl &>/dev/null; then
    log "Installing kubectl..."
    curl -fsSLo /usr/local/bin/kubectl \
        "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl"
    chmod +x /usr/local/bin/kubectl
else
    log "kubectl already installed: $(kubectl version --client --short 2>/dev/null || true)"
fi

# --- Terraform ---
if ! command -v terraform &>/dev/null; then
    log "Installing Terraform..."
    curl -fsSL https://apt.releases.hashicorp.com/gpg \
        | gpg --dearmor -o /usr/share/keyrings/hashicorp-archive-keyring.gpg
    echo "deb [signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] \
        https://apt.releases.hashicorp.com $(lsb_release -cs) main" \
        > /etc/apt/sources.list.d/hashicorp.list
    apt-get update -qq
    apt-get install -y terraform
else
    log "Terraform already installed: $(terraform version | head -1)"
fi

# --- Ansible ---
if ! command -v ansible &>/dev/null; then
    log "Installing Ansible..."
    apt-get install -y ansible
else
    log "Ansible already installed: $(ansible --version | head -1)"
fi

log "Bootstrap complete."
