-- Mastering Databricks Lakeflow | Section 5.4 Zerobus Ingest: Pushing Telematics into Delta | Step 1: Create the target table

CREATE TABLE IF NOT EXISTS fleetpulse_prod.bronze.telematics_raw (
  truck_id       STRING,
  reading_ts     TIMESTAMP,
  lat            DOUBLE,
  lon            DOUBLE,
  speed_kmh      DOUBLE,
  engine_temp_c  DOUBLE
)
COMMENT 'Truck telematics pushed by the fleet gateway through Zerobus Ingest';
