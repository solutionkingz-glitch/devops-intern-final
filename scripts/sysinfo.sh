#!/usr/bin/env bash

set -euo pipefail

echo "=================================="
echo "       SYSTEM INFORMATION"
echo "=================================="

echo
echo "Current User: $(whoami)"
echo "Effective UID: $(id -u)"

echo
echo "Hostname: $(hostname)"
echo "Kernel Release: $(uname -r)"

echo
echo "Current Date: $(date --iso-8601=seconds)"

echo
echo "Disk Usage:"
df -h /

echo
echo "Memory Usage:"
free -h

echo
echo "Docker Daemon Status:"

if docker info >/dev/null 2>&1; then
    echo "Docker daemon is running."
else
    echo "Docker daemon is not running or is inaccessible."
fi

echo
echo "=================================="
echo "       END OF REPORT"
echo "=================================="
