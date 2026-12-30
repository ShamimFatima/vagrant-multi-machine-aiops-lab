#!/usr/bin/env bash
set -e

echo "========== SMOKE TEST =========="

for node in web1 web2; do
    echo "Starting Nginx on $node if required..."
    vagrant ssh "$node" -c \
      "sudo sh -c 'pgrep nginx >/dev/null || nginx'"
done

for node in 172.30.50.11 172.30.50.12; do
    vagrant ssh lb -c "curl -fsS http://$node/ >/dev/null"
    echo "$node HTTP OK"
done

echo "All smoke tests passed."
