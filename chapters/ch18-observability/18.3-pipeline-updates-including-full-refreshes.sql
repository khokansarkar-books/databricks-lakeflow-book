-- Mastering Databricks Lakeflow | Section 18.3 System Tables for Jobs and Pipelines | Pipeline updates, including full refreshes

WITH pipelines AS (
  SELECT workspace_id, pipeline_id, name
  FROM system.lakeflow.pipelines
  QUALIFY row_number() OVER (PARTITION BY workspace_id, pipeline_id ORDER BY change_time DESC) = 1
)
SELECT p.name, u.update_id, u.update_type, u.trigger_type, u.result_state,
       u.full_refresh_selection, u.period_start_time, u.period_end_time
FROM system.lakeflow.pipeline_update_timeline u
JOIN pipelines p USING (workspace_id, pipeline_id)
WHERE p.name LIKE 'fleetpulse%'
  AND u.period_start_time > current_timestamp() - INTERVAL 7 DAYS
ORDER BY u.period_start_time DESC;
