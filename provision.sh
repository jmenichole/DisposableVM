#!/bin/bash
set -e

echo "=== Starting DisposableVM Provisioning ==="

# Update package list
echo "Updating package list..."
apt-get update -qq

# Install basic tools
echo "Installing basic tools..."
apt-get install -y curl wget git build-essential vim unzip apt-transport-https ca-certificates gnupg lsb-release

# Install Python 3 and pip
echo "Installing Python 3..."
apt-get install -y python3 python3-pip python3-venv

# Install Node.js (using NodeSource repository for latest LTS)
echo "Installing Node.js..."
curl -fsSL https://deb.nodesource.com/setup_lts.x | bash -
apt-get install -y nodejs

# Install Docker
echo "Installing Docker..."
curl -fsSL https://get.docker.com -o /tmp/get-docker.sh
sh /tmp/get-docker.sh
usermod -aG docker vagrant

# Install Docker Compose
echo "Installing Docker Compose..."
DOCKER_COMPOSE_VERSION="2.23.0"
curl -L "https://github.com/docker/compose/releases/download/v${DOCKER_COMPOSE_VERSION}/docker-compose-$(uname -s)-$(uname -m)" -o /usr/local/bin/docker-compose
chmod +x /usr/local/bin/docker-compose

# Install OWASP ZAP
echo "Installing OWASP ZAP..."
apt-get install -y default-jre
ZAP_VERSION="2.14.0"
wget -q "https://github.com/zaproxy/zaproxy/releases/download/v${ZAP_VERSION}/ZAP_${ZAP_VERSION}_Linux.tar.gz" -O /tmp/zap.tar.gz
tar -xzf /tmp/zap.tar.gz -C /opt/
ln -sf /opt/ZAP_${ZAP_VERSION}/zap.sh /usr/local/bin/zap

# Install common security tools
echo "Installing security tools..."
apt-get install -y \
    nmap \
    netcat-traditional \
    tcpdump \
    wireshark-common \
    sqlmap \
    nikto \
    dirb \
    hydra \
    john \
    hashcat

# Install Python security tools
echo "Installing Python security tools..."
pip3 install requests beautifulsoup4 pwntools scapy

# Create throwaway user
echo "Creating throwaway user..."
THROWAWAY_USER="bugbounty"
THROWAWAY_PASS="disposable123"
useradd -m -s /bin/bash -G docker ${THROWAWAY_USER}
echo "${THROWAWAY_USER}:${THROWAWAY_PASS}" | chpasswd
echo "${THROWAWAY_USER} ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers.d/${THROWAWAY_USER}

# Create workspace directory
mkdir -p /home/${THROWAWAY_USER}/workspace
chown -R ${THROWAWAY_USER}:${THROWAWAY_USER} /home/${THROWAWAY_USER}/workspace

# Create info file
cat > /home/vagrant/VM_INFO.txt << EOF
====================================
DisposableVM - Security Testing Environment
====================================

Throwaway User Credentials:
  Username: ${THROWAWAY_USER}
  Password: ${THROWAWAY_PASS}

Installed Tools:
  - OWASP ZAP (command: zap)
  - Docker & Docker Compose
  - Python 3 with security libraries
  - Node.js
  - nmap, netcat, tcpdump, wireshark
  - sqlmap, nikto, dirb
  - hydra, john, hashcat

Access the onboarding tutorial:
  http://localhost:8080

Helper Scripts:
  ~/scripts/snapshot.sh  - Create VM snapshot
  ~/scripts/destroy.sh   - Destroy VM and clean up
  ~/scripts/repro.sh     - Restore from snapshot

Workspace: /home/${THROWAWAY_USER}/workspace
====================================
EOF

echo "=== Provisioning Complete ==="
