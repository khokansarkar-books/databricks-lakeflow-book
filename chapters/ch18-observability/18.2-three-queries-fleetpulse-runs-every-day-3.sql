-- Mastering Databricks Lakeflow | Section 18.2 The Pipeline Event Log | Three queries FleetPulse runs every day

SELECT timestamp, origin.pipeline_name, origin.flow_name, message, error
FROM ops.pipeline_events
WHERE level = 'ERROR'
  AND timestamp > current_timestamp() - INTERVAL 1 DAY
ORDER BY timestamp DESC;
