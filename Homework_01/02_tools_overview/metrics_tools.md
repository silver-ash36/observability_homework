# Metrics Tools Overview

## 1. Prometheus

Prometheus is an open-source monitoring and alerting system.
It collects and stores metrics as time-series data.

### How does it work?

Prometheus normally uses a Pull-based model.

This means Prometheus periodically sends HTTP requests
to monitored targets and collects their metrics.

The targets expose metrics through an HTTP endpoint,
usually called /metrics.

Architecture:

Prometheus Server
       |
       | HTTP GET /metrics
       v
Application or Exporter
       |
       v
Time-Series Metrics

### Main Features

- Open-source monitoring system.
- Built-in time-series database.
- Pull-based metric collection.
- PromQL query language.
- Alerting rules and Alertmanager integration.
- Service discovery.
- Integration with Grafana.

### Use Case

Imagine an e-commerce website running on three Linux servers.

Prometheus collects:
- CPU usage
- Memory usage
- HTTP request count
- Application error rate
- Response duration

An engineer can use PromQL to investigate performance
and create alerts when important thresholds are exceeded.

### Best For

- Kubernetes monitoring
- Linux server monitoring
- Application monitoring
- Cloud-native environments
- Infrastructure metrics

## 2. InfluxDB

InfluxDB is a time-series database designed to collect,
store, process, and query timestamped data.

It is useful for workloads that generate large amounts
of time-series data.

### Main Features

- Designed for time-series workloads.
- High-speed data ingestion.
- Efficient time-based queries.
- Data retention and processing capabilities.
- Supports real-time monitoring and analytics.
- Useful for IoT and sensor data.

### Use Case

Imagine a factory with hundreds of temperature sensors.

Each sensor sends measurements every few seconds.

InfluxDB can store these timestamped measurements
and help engineers analyze temperature changes over time.

### Best For

- IoT monitoring
- Industrial sensors
- Network telemetry
- Application metrics
- Real-time time-series analytics

Note:
InfluxDB has multiple product generations, including
InfluxDB 1.x, 2.x, and 3.x. Features and query languages
depend on the selected version.

## 3. Datadog

Datadog is a commercial SaaS observability and monitoring
platform.

It provides infrastructure monitoring, application
performance monitoring, logs, metrics, traces, dashboards,
and alerting.

### How does it work?

Datadog commonly uses an Agent installed on monitored
hosts and integrations with different services.

The collected telemetry is sent to the Datadog platform,
where engineers can search, visualize, and analyze it.

Architecture:

Servers / Applications / Cloud
             |
             v
       Datadog Agent
             |
             v
       Datadog Platform
             |
      +------+------+
      |      |      |
   Metrics  Logs  Traces
      |      |      |
      +------+------+
             |
       Dashboards
       and Alerts

### Main Features

- SaaS-based monitoring.
- Many built-in integrations.
- Infrastructure monitoring.
- Application Performance Monitoring (APM).
- Log management.
- Distributed tracing.
- Dashboards and alerting.
- Cloud and container monitoring.

### Use Case

Imagine a company running applications across
AWS, Docker, and Kubernetes.

The DevOps team wants one platform to investigate
server health, application errors, logs, and traces.

Datadog can collect and correlate this information
in one monitoring platform.

### Best For

- Large cloud environments
- Multi-cloud infrastructure
- Companies needing managed observability
- Teams wanting integrated monitoring
- Organizations that prefer less infrastructure maintenance

## 4. Amazon CloudWatch

Amazon CloudWatch is a monitoring and observability
service provided by Amazon Web Services (AWS).

It helps monitor AWS resources and applications.

### Main Features

- Collects AWS resource metrics.
- Collects and stores logs.
- Creates dashboards.
- Supports alarms and notifications.
- Provides Logs Insights for querying logs.
- Integrates with many AWS services.
- CloudWatch Agent can collect additional system metrics
  from EC2 and on-premises servers.

### Use Case

Imagine a company hosting its website on Amazon EC2.

The operations team wants to monitor:
- EC2 CPU utilization
- Application logs
- Network performance
- Disk and memory usage through an agent
- Application errors

CloudWatch can collect this information and trigger
an alarm when an important condition is detected.

### Best For

- AWS infrastructure monitoring
- EC2 and other AWS resource monitoring
- AWS application logs
- Cloud-based applications
- Organizations already using AWS

## 5. Comparison Table

| Feature | Prometheus | InfluxDB | Datadog | CloudWatch |
|---|---|---|---|---|
| Type | Monitoring system | Time-series database/platform | SaaS platform | AWS managed service |
| Main Purpose | Metrics monitoring | Time-series storage | Full observability | AWS monitoring |
| Deployment | Self-hosted or managed offerings | Self-hosted or cloud options | SaaS | AWS |
| Data Collection | Mainly Pull | Depends on integration | Agent and integrations | AWS integrations and agents |
| Query | PromQL | SQL / InfluxQL depending on version | Datadog query languages | CloudWatch query tools |
| Logs | Not its primary purpose | Not its primary purpose | Yes | Yes |
| Traces | Not its primary purpose | Not its primary purpose | Yes | Supported capabilities |
| Common Use | Kubernetes and infrastructure | IoT and time-series data | Cloud and application observability | AWS resources |

## 6. Practical Example: Choosing a Tool

Scenario A:

A DevOps engineer wants to monitor Kubernetes
and Linux server metrics using open-source tools.

Prometheus is a suitable choice.

Scenario B:

A manufacturing company needs to store measurements
from thousands of temperature sensors.

InfluxDB is a suitable choice.

Scenario C:

A company wants managed monitoring for its applications,
servers, logs, and distributed traces.

Datadog is a suitable choice.

Scenario D:

A company runs most of its infrastructure on AWS
and wants native monitoring of AWS resources.

CloudWatch is a suitable choice.

## Conclusion

Each tool solves a different problem.

Prometheus is widely used for metrics monitoring.
InfluxDB specializes in time-series data storage.
Datadog provides a managed observability platform.
CloudWatch provides monitoring for AWS resources
and applications.

The right tool depends on infrastructure,
budget, data types, and operational requirements.

## Official References

- Prometheus:
  https://prometheus.io/docs/introduction/overview/

- InfluxDB:
  https://docs.influxdata.com/

- Datadog:
  https://docs.datadoghq.com/

- Amazon CloudWatch:
  https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/
