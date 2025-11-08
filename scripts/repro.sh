#!/bin/bash
# repro.sh - Restore VM from a snapshot

set -e

# List available snapshots if no argument provided
if [ $# -eq 0 ]; then
    echo "Available snapshots:"
    vagrant snapshot list
    echo ""
    echo "Usage: ./scripts/repro.sh <snapshot-name>"
    exit 0
fi

SNAPSHOT_NAME="$1"

echo "Restoring from snapshot: ${SNAPSHOT_NAME}"

# Check if vagrant is installed
if ! command -v vagrant &> /dev/null; then
    echo "Error: Vagrant is not installed"
    exit 1
fi

# Restore snapshot
vagrant snapshot restore "${SNAPSHOT_NAME}"

echo "VM restored from snapshot '${SNAPSHOT_NAME}' successfully!"
