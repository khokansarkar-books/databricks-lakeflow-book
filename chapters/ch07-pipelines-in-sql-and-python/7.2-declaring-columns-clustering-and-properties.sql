-- Mastering Databricks Lakeflow | Section 7.2 SQL Essentials | Declaring columns, clustering and properties
-- FRAGMENT: part of a larger file. It does not run on its own.

CREATE OR REFRESH STREAMING TABLE silver.telematics (
  truck_id      STRING NOT NULL,
  reading_ts    TIMESTAMP,
  reading_date  DATE GENERATED ALWAYS AS (CAST(reading_ts AS DATE)),
  lat           DOUBLE,
  lon           DOUBLE,
  speed_kmh     DOUBLE,
  engine_temp_c DOUBLE
)
COMMENT 'Cleaned truck readings, one row per reading'
CLUSTER BY (truck_id, reading_date)
TBLPROPERTIES ('quality' = 'silver')
AS SELECT ...;
