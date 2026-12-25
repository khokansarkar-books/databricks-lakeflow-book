-- Mastering Databricks Lakeflow | Section 8.4 The Quarantine Pattern | FleetPulse fuel quarantine

-- silver/fuel_checked.sql
CREATE TEMPORARY VIEW fuel_checked AS
SELECT *,
  CASE
    WHEN transaction_id IS NULL       THEN 'missing_transaction_id'
    WHEN truck_id IS NULL             THEN 'missing_truck_id'
    WHEN litres IS NULL OR litres <= 0 THEN 'non_positive_litres'
    WHEN _rescued_data IS NOT NULL    THEN 'unparsed_values'
  END AS quarantine_reason
FROM STREAM bronze.fuel_transactions_raw;

-- ops/fuel_quarantine.sql
CREATE OR REFRESH STREAMING TABLE ops.fuel_transactions_quarantine
COMMENT 'Fuel rows that broke a silver rule, kept for review'
AS SELECT *, current_timestamp() AS quarantined_at
FROM STREAM fuel_checked
WHERE quarantine_reason IS NOT NULL;
