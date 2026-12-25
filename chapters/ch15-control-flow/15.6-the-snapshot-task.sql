-- Mastering Databricks Lakeflow | Section 15.6 FleetPulse: The Month-End Close Job | The snapshot task

-- src/month_end/finance_snapshot.sql
INSERT INTO fleetpulse_prod.finance.month_end_snapshots
SELECT *, :run_id AS snapshot_run_id, current_timestamp() AS snapshot_at
FROM fleetpulse_prod.gold.failed_deliveries_monthly
WHERE month = date_trunc('MONTH', CAST(:start_date AS DATE));
