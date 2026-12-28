# Homework 03 - Alert Rules Basics

## Objective
Define Prometheus alert rules for service availability and CPU usage.

## Alert Rules

### 1. InstanceDown
- Expression: up == 0
- Duration: 2 minutes
- Severity: critical
- Purpose: Detect unavailable scrape targets.

### 2. HighCPUUsage
- Expression: rate(process_cpu_seconds_total[5m]) > 0.8
- Duration: 5 minutes
- Severity: warning
- Purpose: Detect high CPU consumption by a monitored process.

### 3. PrometheusTargetDown
- Expression: up{job="test_target"} == 0
- Duration: 1 minute
- Severity: critical
- Purpose: Detect failure of the test target.

## Labels
- severity: Defines alert importance.
- instance and job: Identify the affected target.

## Annotations
- summary: Short alert description.
- description: Detailed information about the problem.

## Validation
Rules are validated using Prometheus promtool.
