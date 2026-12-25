-- Mastering Databricks Lakeflow | Section 19.3 Keep Materialized Views Incremental | Find out what actually happened

SELECT timestamp,
       origin.flow_name,
       details:planning_information.technique_information AS techniques
FROM ops.pipeline_events
WHERE event_type = 'planning_information'
  AND timestamp > current_timestamp() - INTERVAL 7 DAYS
ORDER BY timestamp DESC;
