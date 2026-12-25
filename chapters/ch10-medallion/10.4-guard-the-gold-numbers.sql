-- Mastering Databricks Lakeflow | Section 10.4 Designing Gold | Guard the gold numbers
-- FRAGMENT: part of a larger file. It does not run on its own.

-- In gold.failed_deliveries_monthly
CONSTRAINT failed_not_above_total EXPECT (failed <= shipments) ON VIOLATION FAIL UPDATE

-- In gold.fuel_cost_per_km_daily
CONSTRAINT plausible_cost_per_km EXPECT (cost_per_km BETWEEN 0 AND 10) ON VIOLATION FAIL UPDATE
