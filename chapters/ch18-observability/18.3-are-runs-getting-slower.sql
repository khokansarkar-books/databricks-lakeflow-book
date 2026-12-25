-- Mastering Databricks Lakeflow | Section 18.3 System Tables for Jobs and Pipelines | Are runs getting slower?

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
