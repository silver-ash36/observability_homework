#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if [[ $EUID -ne 0 ]]; then
    echo "Run with sudo."
    exit 1
fi

install -o root -g prometheus -m 0640 \
"$SCRIPT_DIR/prometheus.yml" /etc/prometheus/prometheus.yml

install -o root -g root -m 0644 \
"$SCRIPT_DIR/prometheus.service" /etc/systemd/system/prometheus.service

promtool check config /etc/prometheus/prometheus.yml

systemctl daemon-reload
systemctl enable --now prometheus

systemctl status prometheus --no-pager
curl -fsS http://127.0.0.1:9090/-/healthy

echo
echo "Prometheus setup completed."
