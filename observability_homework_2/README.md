# Observability Homework 2

This homework focuses on Prometheus architecture, Docker-based monitoring,
service discovery, and PromQL.

## Progress

| Section | Topic | Status |
|---|---|---|
| 01 | RED Metrics | Completed |
| 02 | Prometheus Installation with Docker | Completed |
| 03 | Monitoring Stack with Docker Compose | Completed |
| 04 | Prometheus Architecture - Part 1 | Pending |
| 05 | Prometheus Architecture - Part 2 | Pending |
| 06 | PromQL Queries - Part 1 | Pending |
| 07 | PromQL Queries - Part 2 | Pending |

## Section 01 - RED Metrics

- `red_metrics_explanation.md`
- `red_metrics_examples.md`

Covered request rate, error rate, and duration.

## Section 02 - Prometheus with Docker

- `docker-compose.yml`
- `prometheus.yml`
- `start_prometheus.sh`
- `prometheus_docker_status.txt`
- `docker_setup_explanation.md`

Prometheus was deployed and verified using Docker Compose.

## Section 03 - Monitoring Stack with Docker Compose

- `docker-compose.yml`
- `prometheus.yml`
- `start_monitoring_stack.sh`
- `stack_status.txt`
- `docker_compose_explanation.md`

Services:
- Prometheus
- Grafana
- Node Exporter

Verification:
- All three containers running.
- Prometheus readiness check successful.
- Grafana health check successful.
- Node Exporter metrics endpoint responding.
- Prometheus targets reporting `UP`.

Grafana URL: `http://192.168.56.101:3000`
Prometheus URL: `http://192.168.56.101:9090`

To start the stack:

```bash
cd 03_monitoring_install_docker_2
./start_monitoring_stack.sh
