#!/usr/bin/env bash
set -e

echo "========== DIAGNOSTICS =========="
echo "Hostname: $(hostname)"
echo "Disk usage:"
df -h /
echo "Memory:"
free -h
echo "Network:"
ip route
echo "Nginx process:"
pgrep -a nginx || true
echo "HTTP response:"
curl -sS -o /dev/null -w "HTTP %{http_code}\n" http://127.0.0.1/
