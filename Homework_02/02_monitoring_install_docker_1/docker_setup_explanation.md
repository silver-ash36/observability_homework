# Prometheus Installation with Docker

## 1. Objective

Run Prometheus as a Docker container instead of a native system service.

## 2. Docker Compose

The docker-compose.yml file defines the Prometheus service.

- Image: prom/prometheus:latest
- Container name: prometheus
- Host port: 9090
- Container port: 9090
- Restart policy: unless-stopped

## 3. Configuration

The prometheus.yml file defines:

- Scrape interval: 15 seconds
- Evaluation interval: 15 seconds
- Scrape target: localhost:9090

## 4. Persistent Storage

A named Docker volume called prometheus_data stores Prometheus data outside the container writable layer.

## 5. Execution

The start_prometheus.sh script starts the service using Docker Compose and checks its readiness endpoint.

## 6. Verification

- Container status: Up
- Prometheus readiness endpoint: successful
- Prometheus target health: up
- Last scrape error: empty

## 7. Conclusion

Prometheus was successfully deployed with Docker Compose and can scrape its own metrics.
