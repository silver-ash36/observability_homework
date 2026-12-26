#!/usr/bin/env bash
set -euo pipefail

VERSION="3.13.7"
ARCHIVE="prometheus-${VERSION}.linux-amd64.tar.gz"
URL="https://github.com/prometheus/prometheus/releases/download/v${VERSION}/${ARCHIVE}"
SHA256="69b8fa6c5edd912da5f5ad1d8a89520c325cd859a0838b30bf98621e593dac89"

if [[ $EUID -ne 0 ]]; then
    echo "Run with sudo."
    exit 1
fi

getent group prometheus >/dev/null || groupadd --system prometheus

id prometheus >/dev/null 2>&1 || \
useradd --system --no-create-home --shell /usr/sbin/nologin \
--gid prometheus prometheus

install -d -o root -g prometheus -m 0750 /etc/prometheus
install -d -o prometheus -g prometheus -m 0750 /var/lib/prometheus

cd /tmp

if [[ ! -f "$ARCHIVE" ]]; then
    curl -fL "$URL" -o "$ARCHIVE"
fi

echo "$SHA256  $ARCHIVE" | sha256sum -c -

tar -xzf "$ARCHIVE" -C /tmp

install -m 0755 "/tmp/prometheus-${VERSION}.linux-amd64/prometheus" /usr/local/bin/prometheus
install -m 0755 "/tmp/prometheus-${VERSION}.linux-amd64/promtool" /usr/local/bin/promtool

prometheus --version
promtool --version

echo "Prometheus installation completed."
