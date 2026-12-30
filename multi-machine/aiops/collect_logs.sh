#!/usr/bin/env bash
set -e
echo "========== COLLECTING LOGS =========="
for node in web1 web2; do
    echo "$node: $(wc -l < "aiops/results/$node.log") records collected"
done
