CREATE TEMPORARY VIEW customers_source AS
SELECT customer_id, name, region, tier
FROM bronze.customers_raw;
