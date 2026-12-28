# Alerting Architecture and Flow

## 1. Alert vs Notification

An Alert is an event generated when a Prometheus alert rule condition
is met for the configured duration.

A Notification is the message sent to a person or external system
after Alertmanager processes an alert.

## 2. Component Responsibilities

- Prometheus: Collects metrics, evaluates alert rules, and sends
  firing alerts to Alertmanager.
- Alertmanager: Groups, routes, deduplicates, and manages notifications.
- Receiver: Defines the destination for notifications, such as
  Email, Slack, or Webhook.

## 3. Alerting Flow

Metric Collection
    -> Prometheus Rule Evaluation
    -> Alert Pending
    -> Alert Firing
    -> Alertmanager
    -> Receiver
    -> Notification
    -> Human or Automated Action

## 4. Practical Alert Examples

### InstanceDown
- Expression: up == 0
- For: 2 minutes
- Action: Check service status, network connectivity, and logs.
- Notification: Send a critical notification to the operations team.

### HighCPUUsage
- Expression: CPU usage > 80%
- For: 5 minutes
- Action: Investigate high CPU processes and application performance.
- Notification: Send a warning notification to the platform team.

### DiskAlmostFull
- Expression: Disk usage > 85%
- For: 5 minutes
- Action: Identify large files, check logs, and safely free disk space.
- Notification: Send a warning notification to the system administrator.

## 5. Lab Implementation

This lab uses Docker Compose to run Prometheus and Alertmanager.

The PrometheusTargetDown rule was tested with an unavailable
test target (192.0.2.1:9100).

The alert successfully reached the FIRING state and was visible
through the Prometheus alerts API.

Note: The current receiver is a placeholder. A working local
webhook receiver will be configured in the notifications routing section.
