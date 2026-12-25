-- Mastering Databricks Lakeflow | Section 7.2 SQL Essentials | The three statements
-- FRAGMENT: part of a larger file. It does not run on its own.

-- A streaming table: reads new rows only
CREATE OR REFRESH STREAMING TABLE silver.fuel_transactions
AS SELECT ... FROM STREAM bronze.fuel_transactions_raw;

-- A materialized view: keeps a query result correct
CREATE OR REFRESH MATERIALIZED VIEW gold.fuel_cost_daily
AS SELECT ... FROM silver.fuel_transactions GROUP BY ...;

-- A temporary view: a named step, never stored
CREATE TEMPORARY VIEW fuel_source
AS SELECT ... FROM bronze.fuel_transactions_raw;
