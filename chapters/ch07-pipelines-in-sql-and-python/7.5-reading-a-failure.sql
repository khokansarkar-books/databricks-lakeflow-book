-- Mastering Databricks Lakeflow | Section 7.5 Running and Debugging | Reading a failure

SELECT timestamp, event_type, level, message
FROM event_log(TABLE(fleetpulse_dev.silver.fuel_transactions))
WHERE level IN ('ERROR', 'WARN')
ORDER BY timestamp DESC
LIMIT 20;
