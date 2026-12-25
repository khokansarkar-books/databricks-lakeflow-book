-- Mastering Databricks Lakeflow | Section 18.4 Alerts That Reach a Person | Layer 2: SQL alerts on the data

CREATE OR REPLACE VIEW ops.freshness AS
SELECT 'silver.fuel_transactions' AS dataset,
       timestampdiff(MINUTE, max(purchased_at), current_timestamp()) AS minutes_behind,
       26 * 60 AS sla_minutes                  -- daily files, plus two hours' grace
FROM silver.fuel_transactions
UNION ALL
SELECT 'silver.truck_positions_live',
       timestampdiff(MINUTE, max(reading_ts), current_timestamp()),
       10
FROM silver.truck_positions_live;
