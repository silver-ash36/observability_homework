# PromQL Examples

## 1. Check Target Status
up

## 2. HTTP Request Rate
rate(http_requests_total[5m])

## 3. Filter by Labels
http_requests_total{method="GET",status="200"}

## 4. Group Requests by Method
sum by (method) (http_requests_total)

## 5. Increase During One Hour
increase(http_requests_total[1h])

Note: These HTTP metrics require an application that exposes
http_requests_total. They are examples and may not exist in this lab.
