-- Mastering Databricks Lakeflow | Section 6.6 FleetPulse: Source Adapters and the First Silver Tables | The adapter pattern

-- adapters/sim/customers_source.sql
CREATE TEMPORARY VIEW customers_source AS
SELECT customer_id, name, region, tier
FROM bronze.customers_raw;
