# PromQL Basics

PromQL is the query language used by Prometheus to select and analyze metrics.

## Instant Queries
Return metric values at a specific evaluation time.

Example:
up

## Range Queries
Return metric values over a time interval.

Example:
rate(prometheus_http_requests_total[5m])

## Label Selectors
Select metrics using labels.

Example:
http_requests_total{method="GET",status="200"}

## Operators
PromQL supports arithmetic, comparison, and logical operators.

Examples:
- +
- -
- *
- /
- >
- <

## Functions
- rate(): Calculates the per-second average increase of a counter.
- increase(): Calculates the increase over a time range.
- sum(): Adds values.
- avg(): Calculates average values.
- max(): Returns the maximum.
- min(): Returns the minimum.
