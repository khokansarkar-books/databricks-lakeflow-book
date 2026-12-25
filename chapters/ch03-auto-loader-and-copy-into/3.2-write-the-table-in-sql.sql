-- Mastering Databricks Lakeflow | Section 3.2 Your First Bronze Streaming Table | Step 2: Write the table in SQL

CREATE OR REFRESH STREAMING TABLE fuel_transactions_raw
COMMENT 'Fuel-card purchases exactly as delivered by the provider'
AS SELECT
  *,
  _metadata.file_path  AS source_file,
  current_timestamp()  AS ingested_at
FROM STREAM read_files(
  '/Volumes/${catalog}/landing/fuel_cards/',
  format => 'csv',
  header => true
);
