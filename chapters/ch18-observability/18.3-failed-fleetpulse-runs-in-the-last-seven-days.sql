-- Mastering Databricks Lakeflow | Section 18.3 System Tables for Jobs and Pipelines | Failed FleetPulse runs in the last seven days

WITH jobs AS (
  SELECT workspace_id, job_id, name
  FROM system.lakeflow.jobs
  QUALIFY row_number() OVER (PARTITION BY workspace_id, job_id ORDER BY change_time DESC) = 1
)
SELECT j.name, r.run_id, r.period_end_time, r.result_state, r.termination_code
FROM system.lakeflow.job_run_timeline r
JOIN jobs j USING (workspace_id, job_id)
WHERE j.name LIKE 'fleetpulse%'
  AND r.result_state IS NOT NULL
  AND r.result_state <> 'SUCCEEDED'
  AND r.period_start_time > current_timestamp() - INTERVAL 7 DAYS
ORDER BY r.period_end_time DESC;
