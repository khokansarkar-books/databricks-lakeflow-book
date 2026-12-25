-- Section 18.2: how did each update end, and how long did it take?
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

-- Rows written and backlog per flow
SELECT origin.flow_name,
       date_trunc('HOUR', timestamp) AS hour,
       sum(details:flow_progress.metrics.num_output_rows::BIGINT) AS rows_written,
       max(details:flow_progress.metrics.backlog_bytes::BIGINT)   AS max_backlog_bytes
FROM ops.pipeline_events
WHERE event_type = 'flow_progress'
  AND timestamp > current_timestamp() - INTERVAL 1 DAY
GROUP BY ALL
ORDER BY hour DESC, flow_name;

-- Recent errors
SELECT timestamp, origin.pipeline_name, origin.flow_name, message, error
FROM ops.pipeline_events
WHERE level = 'ERROR'
  AND timestamp > current_timestamp() - INTERVAL 1 DAY
ORDER BY timestamp DESC;

-- Section 19.3: were materialized views refreshed incrementally?
SELECT timestamp,
       origin.flow_name,
       details:planning_information.technique_information AS techniques
FROM ops.pipeline_events
WHERE event_type = 'planning_information'
  AND timestamp > current_timestamp() - INTERVAL 7 DAYS
ORDER BY timestamp DESC;
