#!/bin/bash
# snapshot.sh - Create a snapshot of the current VM state

set -e

SNAPSHOT_NAME="${1:-snapshot-$(date +%Y%m%d-%H%M%S)}"

echo "Creating snapshot: ${SNAPSHOT_NAME}"

# Check if we're running inside the VM or on the host
if [ -d "/vagrant" ]; then
    echo "Error: This script should be run from the host machine, not inside the VM"
    echo "Usage: ./scripts/snapshot.sh [snapshot-name]"
    exit 1
fi

# Check if vagrant is installed
if ! command -v vagrant &> /dev/null; then
    echo "Error: Vagrant is not installed"
    exit 1
fi

# Take snapshot
vagrant snapshot save "${SNAPSHOT_NAME}"

echo "Snapshot '${SNAPSHOT_NAME}' created successfully!"
echo "To restore this snapshot, run: vagrant snapshot restore ${SNAPSHOT_NAME}"
