#!/bin/bash
set -e

echo "Starting Prometheus + Alertmanager stack..."
docker compose up -d

echo "Waiting for services..."
sleep 5

echo "Checking containers:"
docker compose ps

echo "Testing Prometheus endpoint..."
curl -fsS http://localhost:9091/-/healthy
echo

echo "Testing Alertmanager endpoint..."
curl -fsS http://localhost:9093/-/healthy
echo

echo "Stack startup checks completed."
