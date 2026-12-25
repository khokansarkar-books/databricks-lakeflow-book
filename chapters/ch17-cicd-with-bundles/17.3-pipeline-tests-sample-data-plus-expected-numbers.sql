-- Mastering Databricks Lakeflow | Section 17.3 Testing Pipelines | Pipeline tests: sample data plus expected numbers

-- tests/pipeline/expected_counts.sql
SELECT assert_true((SELECT count(*) FROM fleetpulse_test.silver.fuel_transactions) = 416,
                   'silver.fuel_transactions should have 416 rows');
SELECT assert_true((SELECT count(*) FROM fleetpulse_test.ops.fuel_transactions_quarantine) = 3,
                   'quarantine should have 3 rows');
SELECT assert_true((SELECT count(*) FROM fleetpulse_test.silver.shipments) = 2100,
                   'silver.shipments should have 2100 rows');
