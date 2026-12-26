#!/bin/bash
set -e

cd "$(dirname "$0")"

echo "Starting monitoring stack..."
docker compose up -d --pull never

wait_for() {
    local name="$1"
    local url="$2"
    local attempts="$3"

    echo "Waiting for $name..."

    for ((i=1; i<=attempts; i++)); do
        if curl -fsS "$url" >/dev/null 2>&1; then
            echo "$name is ready."
            return 0
        fi
        sleep 5
    done

    echo "ERROR: $name did not become ready."
    return 1
}

wait_for "Prometheus" "http://localhost:9090/-/ready" 12
wait_for "Grafana" "http://localhost:3000/api/health" 60
wait_for "Node Exporter" "http://localhost:9100/metrics" 12

echo
echo "All monitoring services are ready."
docker compose ps
