# Observability Homework

Practical DevOps Observability training project.

## Environment

- Ubuntu Server 26.04 LTS
- Docker and Docker Compose
- Prometheus
- Grafana
- Alertmanager
- Node Exporter

## Homework 01 & 02 - Observability Fundamentals

- [x] 01 - Observability Concepts
- [x] 02 - Tools Overview
- [x] 03 - Prometheus Installation
- [ ] 04 - Grafana Installation
- [ ] 05 - Prometheus and Grafana Connection
- [ ] 06 - Metrics Types
- [ ] 07 - Grafana Explore
- [x] 08 - Node Exporter

## Homework 03 - Alerting and Monitoring

- [x] 01 - Alertmanager Setup
- [x] 02 - Alert Rules Basics
- [x] 03 - Notifications Routing Configuration
- [x] 04 - Dashboards and Runbooks Documentation
- [x] 05 - Alert Fatigue and Maintenance

### Implementation Notes

- Prometheus and Alertmanager deployed using Docker Compose.
- Alert rules validated using promtool.
- Alertmanager configuration validated using amtool.
- PrometheusTargetDown successfully reached FIRING state.
- Alert routing examples documented.
- Dashboard queries and runbooks documented.

### Remaining Practical Improvements

- Implement and test a working webhook notification receiver.
- Build and verify Grafana dashboard panels.

## Learning Approach

Learn by building, testing, troubleshooting, and documenting.

Problem first, theory when needed.
