-- Mastering Databricks Lakeflow | Section 18.2 The Pipeline Event Log | Three queries FleetPulse runs every day

SELECT origin.pipeline_name,
       origin.update_id,
       min(timestamp) AS started,
       max(timestamp) AS ended,
       timestampdiff(MINUTE, min(timestamp), max(timestamp)) AS minutes,
       max_by(details:update_progress.state, timestamp) AS final_state
FROM ops.pipeline_events
WHERE event_type = 'update_progress'
  AND timestamp > current_timestamp() - INTERVAL 7 DAYS
GROUP BY ALL
ORDER BY started DESC;
