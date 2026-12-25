-- Views from Chapters 8 and 18. Run after the first run of both pipelines,
-- because they read the event logs those runs create.
USE CATALOG fleetpulse_dev;

-- Section 18.2
CREATE OR REPLACE VIEW ops.pipeline_events AS
SELECT * FROM ops.ingest_event_log
UNION ALL
SELECT * FROM ops.transform_event_log;

-- Section 8.5
CREATE OR REPLACE VIEW ops.data_quality_daily AS
WITH expectations AS (
  SELECT
    to_date(timestamp) AS run_date,
    explode(from_json(
      details:flow_progress.data_quality.expectations,
      'array<struct<name:string, dataset:string, passed_records:bigint, failed_records:bigint>>'
    )) AS e
  FROM ops.transform_event_log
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

-- Section 18.4. The second half needs the optional fleetpulse_live pipeline, so it is commented out.
CREATE OR REPLACE VIEW ops.freshness AS
SELECT 'silver.fuel_transactions' AS dataset,
       timestampdiff(MINUTE, max(purchased_at), current_timestamp()) AS minutes_behind,
       26 * 60 AS sla_minutes                  -- daily files, plus two hours' grace
FROM silver.fuel_transactions
-- UNION ALL
-- SELECT 'silver.truck_positions_live',
--        timestampdiff(MINUTE, max(reading_ts), current_timestamp()),
--        10
-- FROM silver.truck_positions_live
;
