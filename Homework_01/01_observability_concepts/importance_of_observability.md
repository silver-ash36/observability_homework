# Importance of Observability

## 1. What is Observability?

Observability is the ability to understand the internal state and behavior
of a system by examining the data it produces.

It helps engineers investigate problems that were not necessarily known
or predicted before they happened.

For example, when a website becomes slow, engineers can use metrics,
logs, and traces to discover which component is responsible.

## 2. Why is Observability Important in DevOps?

Observability is important because:

1. It helps engineers find the root cause of failures.
2. It reduces troubleshooting and recovery time.
3. It helps detect performance problems and resource bottlenecks.
4. It provides visibility into distributed systems.
5. It helps teams make decisions based on real system data.

Practical example:

An e-commerce website becomes slow during a sale.
Observability can help identify whether the problem is caused by
the database, application, network, or server resources.

## 3. Monitoring vs Observability

Monitoring is the process of collecting and checking predefined
measurements to determine whether a system is healthy.

Observability goes further. It helps engineers investigate why
a system behaves in a particular way, including unexpected problems.

| Monitoring | Observability |
|---|---|
| Checks predefined conditions | Helps investigate unknown problems |
| Uses dashboards and alerts | Uses metrics, logs, and traces together |
| Answers: Is something wrong? | Helps answer: Why is it wrong? |
| Often focuses on known failure conditions | Supports deeper troubleshooting |

Monitoring can detect a high CPU alert.
Observability can help investigate which service or operation
is causing the high CPU usage.

Note: Monitoring can also be proactive. Observability does not
automatically prevent failures; it provides the data needed
to understand and respond to them.

## 4. The Three Pillars of Observability

### Metrics
Numerical measurements collected over time.

Examples:
- CPU usage: 75%
- Memory usage: 80%
- HTTP error rate: 5%
- Request duration: 250 ms

Metrics help identify trends and abnormal system behavior.

### Logs
Timestamped records of events that happen inside an application
or system.

Example:
2026-12-14 10:30:00 ERROR Database connection timeout

Logs provide details about what happened.

### Traces
Traces show the path of a request as it travels through
different services in a distributed system.

Example:
User Request -> API Gateway -> Backend -> Database

Traces help identify which service or operation adds latency.

## 5. Real-World Scenario: A Slow Website

Imagine an e-commerce website becomes slow.

### Step 1: Metrics
Metrics show that the average HTTP response time has increased
from 200 ms to 2 seconds.

CPU usage is normal, but database connections are almost full.

### Step 2: Logs
Application logs show repeated database connection timeout errors.

### Step 3: Traces
Distributed traces show that most of the request duration
is spent waiting for the database response.

### Result
The investigation indicates that database connection saturation
is the main cause of the slowdown.

The engineering team can then investigate database capacity,
connection pooling, and inefficient queries.

## Conclusion

Monitoring helps detect known problems.
Observability helps engineers investigate system behavior
and discover the root cause of unexpected problems.

Metrics show what is happening.
Logs explain events.
Traces show where time is spent across services.
Together, they provide a clearer view of system health.
