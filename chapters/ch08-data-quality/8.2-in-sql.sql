-- Mastering Databricks Lakeflow | Section 8.2 Expectations and Their Three Actions | In SQL
-- FRAGMENT: part of a larger file. It does not run on its own.

CREATE OR REFRESH STREAMING TABLE silver.fuel_transactions (
  transaction_id STRING,
  ...,
  CONSTRAINT has_transaction_id EXPECT (transaction_id IS NOT NULL) ON VIOLATION DROP ROW,
  CONSTRAINT positive_litres    EXPECT (litres > 0)                 ON VIOLATION DROP ROW,
  CONSTRAINT plausible_price    EXPECT (price_per_litre BETWEEN 0.5 AND 5.0),
  CONSTRAINT nothing_rescued    EXPECT (_rescued_data IS NULL)
)
AS SELECT ...;
