#!/bin/bash
# destroy.sh - Destroy the VM and clean up

set -e

echo "WARNING: This will destroy the DisposableVM and all data inside it."
read -p "Are you sure you want to continue? (yes/no): " -r
echo

if [[ ! $REPLY =~ ^[Yy][Ee][Ss]$ ]]; then
    echo "Aborted."
    exit 0
fi

echo "Destroying DisposableVM..."

# Check if vagrant is installed
if ! command -v vagrant &> /dev/null; then
    echo "Error: Vagrant is not installed"
    exit 1
fi

# Destroy the VM
vagrant destroy -f

echo "DisposableVM has been destroyed."
echo "To create a new VM, run: vagrant up"
