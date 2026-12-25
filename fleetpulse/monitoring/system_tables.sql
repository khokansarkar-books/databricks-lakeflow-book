-- Section 18.3: failed runs in the last seven days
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

-- Are runs getting slower?
WITH runs AS (
  SELECT workspace_id, job_id, run_id,
         min(period_start_time) AS started,
         sum(unix_timestamp(period_end_time) - unix_timestamp(period_start_time)) AS run_seconds
  FROM system.lakeflow.job_run_timeline
  WHERE period_start_time > current_timestamp() - INTERVAL 30 DAYS
  GROUP BY ALL
)
SELECT to_date(started) AS run_date,
       job_id,
       count(*) AS runs,
       percentile_approx(run_seconds, 0.5)  AS median_seconds,
       percentile_approx(run_seconds, 0.95) AS p95_seconds
FROM runs
GROUP BY ALL
ORDER BY run_date DESC;

-- Pipeline updates, including full refreshes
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
