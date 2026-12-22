# Prometheus Metric Types

## 1. Counter

A Counter is a cumulative metric that only increases or resets when the process restarts.

Example: Total number of HTTP requests.

## 2. Gauge

A Gauge represents a value that can increase or decrease.

Example: Current memory usage or CPU temperature.

## 3. Histogram

A Histogram samples observations and groups them into configurable buckets. It also tracks the total count and sum of observations.

Example: HTTP request duration distribution.

## 4. Summary

A Summary samples observations and calculates configured quantiles over observed samples. It also tracks count and sum.

Example: Request latency quantiles.

## 5. Comparison

- Counter: cumulative count.
- Gauge: current value.
- Histogram: observations grouped into buckets.
- Summary: observations with calculated quantiles.

## 6. Result

These metric types help monitor application behavior and system performance.
