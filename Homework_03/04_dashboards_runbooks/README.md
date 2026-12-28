# Homework 03 - Dashboards and Runbooks

## Objective
Document useful monitoring queries and operational procedures.

## Dashboard Panels

### 1. Target Availability
PromQL:
up

Purpose:
Shows whether monitored targets are available.

### 2. CPU Usage
PromQL:
rate(process_cpu_seconds_total[5m])

Purpose:
Shows the CPU usage rate of monitored processes.

### 3. Memory Usage
PromQL:
process_resident_memory_bytes

Purpose:
Shows the resident memory used by a process.

### 4. Active Alerts
PromQL:
ALERTS{alertstate="firing"}

Purpose:
Shows currently firing alerts.

## Runbook: Target Down

1. Check the target status in Prometheus.
2. Verify network connectivity.
3. Check whether the target service is running.
4. Inspect service logs.
5. Restore the service if necessary.
6. Verify that the target status returns to UP.

## Runbook: High CPU Usage

1. Check CPU usage metrics.
2. Identify resource-intensive processes.
3. Inspect application and system logs.
4. Investigate unusual workloads.
5. Apply corrective actions.
6. Verify CPU usage returns to normal.

## Runbook: High Memory Usage

1. Check memory metrics.
2. Identify processes consuming excessive memory.
3. Inspect application logs.
4. Investigate possible memory leaks.
5. Apply corrective actions.
6. Verify memory usage.

## Result
Dashboard panel definitions and operational runbooks are documented.
