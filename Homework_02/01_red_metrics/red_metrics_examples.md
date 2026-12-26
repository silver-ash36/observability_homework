# RED Metrics PromQL Examples

## 1. Rate

Measures HTTP requests per second over five minutes.

Query: rate(http_requests_total[5m])

## 2. Errors

Calculates the ratio of HTTP 5xx errors to all requests.

Query: rate(http_requests_total{status=~"5.."}[5m]) / rate(http_requests_total[5m])

Multiply the result by 100 to get a percentage.

## 3. Duration

Calculates the 95th percentile of request duration.

Query: histogram_quantile(0.95, rate(http_request_duration_seconds_bucket[5m]))

## 4. Important Notes

- Rate measures the average per-second increase of a counter.
- Errors can be identified using HTTP status codes.
- Duration is commonly measured using Histogram or Summary metrics.
- Histogram buckets help calculate latency percentiles.

## 5. Conclusion

RED metrics show traffic, failures, and response time.
