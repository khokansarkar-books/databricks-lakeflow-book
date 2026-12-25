-- Mastering Databricks Lakeflow | Section 6.1 Imperative versus Declarative

CREATE OR REFRESH STREAMING TABLE fuel_transactions
AS SELECT * FROM STREAM bronze.fuel_transactions_raw;

CREATE OR REFRESH MATERIALIZED VIEW fuel_cost_daily
AS SELECT truck_id, to_date(purchased_at) AS fuel_date,
          sum(litres * price_per_litre) AS fuel_cost
   FROM fuel_transactions
   GROUP BY truck_id, to_date(purchased_at);
