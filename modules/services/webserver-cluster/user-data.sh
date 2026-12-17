#!/bin/bash
set -euxo pipefail
if ! command -v python3 >/dev/null; then
  dnf install -y python3
fi

mkdir -p /var/www/html
cat > /var/www/html/index.html <<EOF
<h1>Hello, World</h1>
<p>DB address: ${db_address}</p>
<p>DB port: ${db_port}</p>
EOF

nohup python3 -m http.server ${server_port} \
--bind 0.0.0.0 --directory /var/www/html \
>/var/log/python-http-server.log 2>&1 &

