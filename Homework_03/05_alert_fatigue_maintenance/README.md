# Homework 03 - Alert Fatigue and Maintenance

## Objective
Understand alert fatigue and document practices for maintaining reliable alerts.

## What Is Alert Fatigue?
Alert fatigue happens when operators receive too many alerts,
including repeated, unnecessary, or low-priority notifications.

This can cause important alerts to be ignored.

## Common Causes
- Alerts with overly sensitive thresholds.
- Duplicate notifications.
- Alerts without clear operational actions.
- Temporary failures triggering unnecessary alerts.
- Incorrect alert severity.

## Prevention Strategies

### 1. Use Appropriate Thresholds
Set thresholds based on normal system behavior.

### 2. Configure Alert Duration
Use the "for" field to avoid alerts caused by short-lived issues.

### 3. Group Related Alerts
Group alerts by alert name and severity.

### 4. Set Alert Priorities
Use critical and warning severities appropriately.

### 5. Review and Remove Unnecessary Alerts
Regularly review alert rules and remove obsolete ones.

### 6. Write Actionable Notifications
Every alert should include a clear summary, description, and response action.

## Maintenance Checklist
- Review alert thresholds regularly.
- Verify notification destinations.
- Test alert rules.
- Check for duplicate alerts.
- Review resolved and firing alerts.
- Update runbooks when procedures change.

## Result
Alert fatigue prevention and alert maintenance practices are documented.
