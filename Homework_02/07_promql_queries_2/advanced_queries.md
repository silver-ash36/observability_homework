# Advanced PromQL Queries

## 1. 95th Percentile Request Duration
histogram_quantile(0.95, rate(http_request_duration_seconds_bucket[5m]))

## 2. Compare Short and Long Request Rates
rate(http_requests_total[5m]) / rate(http_requests_total[15m])

## 3. HTTP Error Percentage
sum(rate(http_requests_total{status=~"5.."}[5m]))
/
sum(rate(http_requests_total[5m])) * 100

## 4. Extract Host from Instance
label_replace(up, "new_label", "$1", "instance", "(.*):.*")

## 5. Time Since Process Start
time() - process_start_time_seconds

Note: These queries require the corresponding application metrics.
