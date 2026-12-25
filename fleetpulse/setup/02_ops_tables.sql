-- Run once per environment, after 01_create_objects.sql and before the first pipeline run.
-- For test and production, replace fleetpulse_dev.

USE CATALOG fleetpulse_dev;

-- Quality rules read by src/silver/telematics.py (sections 8.3 and 8.6)
CREATE TABLE IF NOT EXISTS ops.quality_rules (
  dataset    STRING,   -- e.g. 'silver.telematics'
  rule_name  STRING,
  condition  STRING,   -- a SQL condition that is true for good rows
  action     STRING    -- 'warn' or 'drop'
);

-- The five telematics rules from the table in section 8.6.
-- INSERT OVERWRITE makes this script safe to rerun, but it replaces rules you added by hand.
INSERT OVERWRITE ops.quality_rules VALUES
  ('silver.telematics', 'has_truck_id',   'truck_id IS NOT NULL',                'drop'),
  ('silver.telematics', 'has_timestamp',  'reading_ts IS NOT NULL',              'drop'),
  ('silver.telematics', 'has_position',   'lat IS NOT NULL AND lon IS NOT NULL', 'warn'),
  ('silver.telematics', 'speed_in_range', 'speed_kmh BETWEEN 0 AND 140',         'warn'),
  ('silver.telematics', 'engine_temp_ok', 'engine_temp_c BETWEEN 60 AND 120',    'warn');

-- Run audit written by the write_run_audit task (section 15.3).
-- Companion addition: the book describes this table but does not print its definition.
CREATE TABLE IF NOT EXISTS ops.job_run_audit (
  job_name         STRING,
  run_id           STRING,
  trigger_type     STRING,
  ingest_result    STRING,
  transform_result STRING,
  reconcile_result STRING,
  recorded_at      TIMESTAMP
);
