-- Mastering Databricks Lakeflow | Section 19.3 Keep Materialized Views Incremental | Conditions for incremental refresh
-- FRAGMENT: part of a larger file. It does not run on its own.

ALTER TABLE <catalog>.<schema>.<source_table> SET TBLPROPERTIES (
  'delta.enableDeletionVectors' = true,
  'delta.enableRowTracking'     = true,
  'delta.enableChangeDataFeed'  = true
);
