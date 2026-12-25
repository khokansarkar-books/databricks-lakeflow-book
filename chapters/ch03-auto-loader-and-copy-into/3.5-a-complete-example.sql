-- Mastering Databricks Lakeflow | Section 3.5 COPY INTO for Simple Batch Loads | A complete example

-- 1. Create an empty table; COPY INTO fills in the columns
CREATE TABLE IF NOT EXISTS fleetpulse_dev.ops.fuel_finance_copy;

-- 2. Load any files not loaded before
COPY INTO fleetpulse_dev.ops.fuel_finance_copy
FROM (
  SELECT *, _metadata.file_path AS source_file
  FROM '/Volumes/fleetpulse_dev/landing/fuel_cards/'
)
FILEFORMAT = CSV
FORMAT_OPTIONS ('header' = 'true', 'inferSchema' = 'true')
COPY_OPTIONS  ('mergeSchema' = 'true');
