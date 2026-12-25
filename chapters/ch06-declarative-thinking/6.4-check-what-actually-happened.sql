-- Mastering Databricks Lakeflow | Section 6.4 Materialized Views and Incremental Refresh | Check what actually happened

SELECT timestamp, message
FROM event_log(TABLE(fleetpulse_dev.gold.fuel_cost_daily))
WHERE event_type = 'planning_information'
ORDER BY timestamp DESC;
