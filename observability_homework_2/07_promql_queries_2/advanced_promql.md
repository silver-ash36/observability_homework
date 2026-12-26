# Advanced PromQL

## 1. Histograms
Histograms track observations in buckets.
They are useful for measuring request durations.

## 2. Quantiles
histogram_quantile() calculates an estimated quantile from histogram buckets.

Example:
histogram_quantile(0.95, rate(http_request_duration_seconds_bucket[5m]))

## 3. Subqueries
Subqueries allow a PromQL expression to be evaluated over a range of time.

## 4. Vector Matching
Vector matching combines time series based on their labels.

## 5. Recording Rules
Recording rules precompute frequently used expressions and store their results
as new time series.
