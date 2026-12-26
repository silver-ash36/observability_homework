# Prometheus Components

## 1. Prometheus Server
Collects metrics, evaluates queries, and stores time-series data.

## 2. Exporters
Expose metrics from systems and applications.
Example: Node Exporter exposes Linux system metrics.

## 3. Pushgateway
Allows short-lived batch jobs to push metrics to Prometheus.

## 4. Alertmanager
Manages alerts received from Prometheus and routes notifications.

## 5. Time Series Database (TSDB)
Stores metric samples with timestamps and labels.

## 6. Service Discovery
Finds targets that Prometheus should monitor.

## 7. Grafana
Queries Prometheus and visualizes metrics through dashboards.
Grafana is an external visualization tool, not an internal Prometheus component.
