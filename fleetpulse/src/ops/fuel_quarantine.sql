CREATE OR REFRESH STREAMING TABLE ops.fuel_transactions_quarantine
COMMENT 'Fuel rows that broke a silver rule, kept for review'
AS SELECT *, current_timestamp() AS quarantined_at
FROM STREAM fuel_checked
WHERE quarantine_reason IS NOT NULL;
