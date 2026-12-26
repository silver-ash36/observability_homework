# Docker Compose Monitoring Stack

## Services

The monitoring stack contains three services:

- Prometheus: Collects and stores metrics.
- Grafana: Visualizes metrics through dashboards.
- Node Exporter: Exposes host system metrics.

## Docker Network

The monitoring bridge network allows containers to communicate
with each other using their service names.

For example, Prometheus can scrape Node Exporter at:

node_exporter:9100

## Volumes

Named volumes provide persistent storage:

- prometheus_data: Stores Prometheus time-series data.
- grafana_data: Stores Grafana database and configuration data.

Container recreation does not remove these volumes.

## Restart Policy

The restart policy `unless-stopped` automatically restarts
containers after failures or Docker restarts, unless they
have been explicitly stopped.

## depends_on

Grafana uses `depends_on` to establish startup order after
Prometheus.

Note: depends_on alone does not guarantee that Prometheus
is ready to accept requests.

## Node Exporter Host Mounts

Node Exporter uses read-only host mounts:

- /proc: Process and kernel information.
- /sys: System and hardware information.
- /: Host filesystem information.

These mounts allow Node Exporter to collect host metrics
from inside its container.

## Ports

- Prometheus: 9090
- Grafana: 3000
- Node Exporter: 9100
