#!/usr/bin/env bash
set -e

echo "========== BOOTSTRAP =========="
export DEBIAN_FRONTEND=noninteractive

apt-get update -y
apt-get install -y nginx curl

cat > /var/www/html/index.html <<HTML
<html>
<body>
<h1>Vagrant Multi-Machine Lab</h1>
<p>Node: $(hostname)</p>
<p>Nginx provisioned successfully.</p>
</body>
</html>
HTML

nginx -t
pgrep nginx >/dev/null || nginx

echo "Bootstrap completed on $(hostname)"
