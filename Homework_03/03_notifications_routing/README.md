# Homework 03 - Notifications Routing

## Objective
Configure Alertmanager to route alerts based on their severity.

## Routing Strategy

### Critical Alerts
- Severity: critical
- Receiver: critical-webhook
- Purpose: Handle urgent service failures.

### Warning Alerts
- Severity: warning
- Receiver: warning-webhook
- Purpose: Handle non-critical issues.

## Grouping
Alerts are grouped by:
- alertname
- severity

## Notification Timing
- Group wait: 10 seconds
- Group interval: 30 seconds
- Repeat interval: 4 hours

## Receivers
Webhook receivers are defined as notification destinations.
A working local webhook integration will be tested separately.

## Result
Alert routing rules and notification destinations are documented.
