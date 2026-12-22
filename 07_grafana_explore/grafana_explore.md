# Grafana Explore

## 1. Purpose

Grafana Explore is used to investigate metrics and test PromQL queries without creating a dashboard.

## 2. Open Explore

1. Open Grafana in the browser.
2. Select Explore from the left menu.
3. Select the Prometheus data source.
4. Enter a query and run it.

## 3. Basic PromQL Queries

### Target Status

Query: up

Shows monitored targets. Value 1 means UP.

### CPU Metrics

Query: node_cpu_seconds_total

Shows cumulative CPU time in seconds by CPU core and mode.

### Available Memory

Query: node_memory_MemAvailable_bytes

Shows available system memory in bytes.

### Available Disk Space

Query: node_filesystem_avail_bytes

Shows available filesystem space in bytes.

## 4. CPU Usage Query

Query: 100 * (1 - avg by (instance) (rate(node_cpu_seconds_total{mode="idle"}[5m])))

Calculates CPU usage percentage over the last five minutes.

## 5. Result

Grafana Explore helps engineers investigate metrics, test PromQL queries, and troubleshoot monitoring problems before adding queries to dashboards.
