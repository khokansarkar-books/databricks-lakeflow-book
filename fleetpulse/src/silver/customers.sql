CREATE OR REFRESH MATERIALIZED VIEW silver.customers
COMMENT 'Current customers in FleetPulse vocabulary'
AS SELECT customer_id, name, region, tier
FROM customers_source;
