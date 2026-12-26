# Prometheus Service Discovery

Service Discovery allows Prometheus to identify monitoring targets.

## 1. Static Configuration
Targets are manually defined in prometheus.yml.
Example: localhost:9090

## 2. File-Based Service Discovery
Prometheus reads targets from external JSON or YAML files.
When the files change, Prometheus refreshes the targets automatically.

## 3. DNS-Based Service Discovery
Prometheus can use DNS records to discover targets dynamically.

## Benefits
- Easier management of multiple targets.
- Less manual configuration.
- Supports dynamic infrastructure.
