-- Mastering Databricks Lakeflow | Section 3.3 Schema Inference, Evolution and Rescued Data | Schema hints: fixing what inference gets wrong
-- FRAGMENT: part of a larger file. It does not run on its own.

FROM STREAM read_files(
  '/Volumes/${catalog}/landing/fuel_cards/',
  format      => 'csv',
  header      => true,
  schemaHints => 'transaction_id STRING, station STRING, purchased_at TIMESTAMP'
)
