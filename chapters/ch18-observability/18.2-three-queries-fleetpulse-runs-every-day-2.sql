-- Mastering Databricks Lakeflow | Section 18.2 The Pipeline Event Log | Three queries FleetPulse runs every day

SELECT origin.flow_name,
       date_trunc('HOUR', timestamp) AS hour,
       sum(details:flow_progress.metrics.num_output_rows::BIGINT) AS rows_written,
       max(details:flow_progress.metrics.backlog_bytes::BIGINT)   AS max_backlog_bytes
FROM ops.pipeline_events
WHERE event_type = 'flow_progress'
  AND timestamp > current_timestamp() - INTERVAL 1 DAY
GROUP BY ALL
ORDER BY hour DESC, flow_name;
