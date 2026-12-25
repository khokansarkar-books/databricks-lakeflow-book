-- Mastering Databricks Lakeflow | Section 8.5 Measuring Quality | In the event log

-- Rows passed and failed per rule per day
WITH expectations AS (
  SELECT
    to_date(timestamp) AS run_date,
    explode(from_json(
      details:flow_progress.data_quality.expectations,
      'array<struct<name:string, dataset:string, passed_records:bigint, failed_records:bigint>>'
    )) AS e
  FROM fleetpulse_dev.ops.transform_event_log
  WHERE event_type = 'flow_progress'
)
SELECT run_date,
       e.dataset,
       e.name                AS rule,
       sum(e.passed_records) AS passed,
       sum(e.failed_records) AS failed,
       round(100 * sum(e.failed_records)
             / nullif(sum(e.passed_records) + sum(e.failed_records), 0), 2) AS failed_pct
FROM expectations
GROUP BY ALL
ORDER BY run_date DESC, failed_pct DESC;
