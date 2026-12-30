#!/usr/bin/env bash
set -e

echo "========== SYSTEM FACTS =========="
echo "Hostname: $(hostname)"
echo "Operating System:"
cat /etc/os-release | head -5
echo "Kernel: $(uname -r)"
echo "IP Addresses:"
ip -brief address
echo "Python:"
python3 --version
echo "Nginx:"
nginx -v 2>&1 || true
