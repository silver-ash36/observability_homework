# Advanced Prometheus Configuration

## external_labels
Adds labels to metrics when communicating with external systems.
Useful for identifying a cluster or environment.

## relabel_configs
Modifies or creates labels before metrics are stored.
It can change instance and job labels.

## scrape_interval
Defines how frequently Prometheus collects metrics.
The global default is 15 seconds.

## file_sd_configs
Loads monitoring targets from external JSON or YAML files.
The refresh_interval controls how often Prometheus checks those files.

## Service Discovery
Service Discovery identifies targets for Prometheus.
It supports static, file-based, and DNS-based discovery.

## Important
The app1 and app2 targets are examples. They must exist and be reachable
before Prometheus can successfully scrape them.
