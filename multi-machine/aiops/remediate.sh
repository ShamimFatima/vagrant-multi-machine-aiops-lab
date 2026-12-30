#!/usr/bin/env bash
set -e

echo "========== AIOPS REMEDIATION =========="

cat > host_vars/web2.yml <<'YAML'
fault_rate: 0
YAML

echo "web2 fault rate reset to 0%."
