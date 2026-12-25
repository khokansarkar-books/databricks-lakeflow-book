-- Mastering Databricks Lakeflow | Section 9.3 SCD Type 2: Keeping History | Three questions SCD type 2 answers

-- 1. Current state: the open version of each key
SELECT * FROM silver.shipment_status_history WHERE __END_AT IS NULL;

-- 2. State as of a past moment
SELECT * FROM silver.shipment_status_history
WHERE __START_AT <= TIMESTAMP '2026-11-04 12:00'
  AND (__END_AT > TIMESTAMP '2026-11-04 12:00' OR __END_AT IS NULL);

-- 3. Time spent in each status, in hours
SELECT shipment_id, status,
       (unix_timestamp(coalesce(__END_AT, current_timestamp()))
        - unix_timestamp(__START_AT)) / 3600 AS hours_in_status
FROM silver.shipment_status_history;
