#!/bin/bash
set -e

cd "$(dirname "$0")"

echo "Starting Prometheus with Docker Compose..."
docker compose up -d

echo "Waiting for Prometheus..."
for i in {1..20}; do
    if curl -fsS http://localhost:9090/-/ready >/dev/null; then
        echo "Prometheus is ready."
        break
    fi
    sleep 2
done

curl -fsS http://localhost:9090/-/ready >/dev/null

echo "Container status:"
docker compose ps

echo "Prometheus is running successfully."
