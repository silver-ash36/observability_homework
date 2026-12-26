# Recording Rules

Recording rules allow Prometheus to precompute frequently used expressions.

## Benefits
- Reduce query processing time.
- Improve dashboard performance.
- Reuse calculated metrics.

## Configuration
Recording rules are defined in YAML files and loaded through rule_files
in prometheus.yml.

## Recording Rules vs Alerting Rules
Recording rules save calculated time series.
Alerting rules evaluate conditions and generate alerts.

## histogram_quantile
Calculates a quantile from histogram bucket data.

## label_replace
Creates or modifies labels using a regular expression.
