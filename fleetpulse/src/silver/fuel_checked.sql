CREATE TEMPORARY VIEW fuel_checked AS
SELECT *,
  CASE
    WHEN transaction_id IS NULL       THEN 'missing_transaction_id'
    WHEN truck_id IS NULL             THEN 'missing_truck_id'
    WHEN litres IS NULL OR litres <= 0 THEN 'non_positive_litres'
    WHEN _rescued_data IS NOT NULL    THEN 'unparsed_values'
  END AS quarantine_reason
FROM STREAM bronze.fuel_transactions_raw;
