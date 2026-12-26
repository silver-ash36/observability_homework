# Node Exporter Setup

## 1. Overview

Node Exporter collects hardware and operating system metrics from Linux servers and exposes them for Prometheus.

Metrics include:
- CPU usage
- Memory usage
- Disk usage
- Filesystem information
- Network statistics

## 2. Installation

Installed Node Exporter using Ubuntu package manager:

```bash
sudo apt update
sudo apt install prometheus-node-exporter -y
```

## 3. Service Management

Enable and start the service:

```bash
sudo systemctl enable --now prometheus-node-exporter
```

Check service status:

```bash
systemctl status prometheus-node-exporter
```

## 4. Metrics Endpoint

Node Exporter exposes metrics on port 9100.

```bash
curl http://127.0.0.1:9100/metrics
```

## 5. Prometheus Configuration

Added the following scrape job to `/etc/prometheus/prometheus.yml`:

```yaml
- job_name: "node_exporter"
  static_configs:
    - targets: ["localhost:9100"]
```

Validate and restart Prometheus:

```bash
sudo promtool check config /etc/prometheus/prometheus.yml
sudo systemctl restart prometheus
```

## 6. Target Verification

Verified both Prometheus targets through the Prometheus Targets API:

- Prometheus: UP
- Node Exporter: UP

## 7. Result

Node Exporter is installed, enabled, and running.
Prometheus successfully scrapes Node Exporter metrics.
Metrics are available for visualization in Grafana.
