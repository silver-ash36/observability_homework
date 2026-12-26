# Prometheus Architecture

## 1. Overview
Prometheus is an open-source monitoring and alerting system.
It collects, stores, and queries time-series metrics.

## 2. Pull vs Push
- Pull: Prometheus periodically requests metrics from targets.
- Push: Applications send metrics to a receiving endpoint.
- Prometheus mainly uses the Pull model.
- Pushgateway supports specific short-lived jobs.

## 3. Scraping
Scraping is the process of periodically collecting metrics from HTTP endpoints.
The default scrape interval is 15 seconds.

## 4. Prometheus Server
The Prometheus server is responsible for:
- Discovering monitoring targets.
- Scraping metrics.
- Processing queries.
- Storing time-series data.

## 5. Exporters
Exporters expose metrics in Prometheus format.
Node Exporter provides Linux system metrics such as CPU, memory, and filesystem data.

## 6. TSDB and Storage
Prometheus stores metrics in its Time Series Database (TSDB).
Each time series is identified by a metric name and labels.
Data is stored with timestamps and values.
Retention settings control how long data is kept.

## 7. Service Discovery
Service discovery finds monitoring targets automatically or through static configuration.

## 8. Alertmanager
Alertmanager receives alerts from Prometheus and handles grouping, deduplication,
silencing, and routing notifications.

## 9. High Availability
High availability can be achieved by running multiple Prometheus servers
with independent data collection and storage.
