# Prometheus and Grafana Connection

## 1. Architecture

Prometheus collects and stores metrics. Grafana queries Prometheus and visualizes the results.

## 2. Add Prometheus Data Source

Configured a Prometheus data source in Grafana using this URL: http://127.0.0.1:9090

Grafana and Prometheus run on the same VM, so localhost is used.

## 3. Connection Verification

Clicked Save & test. Grafana reported: Successfully queried the Prometheus API.

## 4. Target Verification

Both Prometheus scrape targets were confirmed UP:
- Prometheus: localhost:9090
- Node Exporter: localhost:9100

## 5. Result

Grafana successfully connects to Prometheus. The data source is ready for dashboards and queries.
