-- Mastering Databricks Lakeflow | Section 6.5 Views, Flows and Sinks | Temporary views

CREATE TEMPORARY VIEW fuel_source AS
SELECT transaction_id, truck_id, litres, price_per_litre, purchased_at, source_file
FROM bronze.fuel_transactions_raw;
