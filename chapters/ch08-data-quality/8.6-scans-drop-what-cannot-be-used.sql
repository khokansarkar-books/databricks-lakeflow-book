-- Mastering Databricks Lakeflow | Section 8.6 FleetPulse: Quality Rules for Fuel, Scans and Telematics | Scans: drop what cannot be used
-- FRAGMENT: part of a larger file. It does not run on its own.

  CONSTRAINT has_scan_id     EXPECT (scan_id IS NOT NULL)                ON VIOLATION DROP ROW,
  CONSTRAINT known_scan_type EXPECT (scan_type IN ('LOAD', 'UNLOAD'))    ON VIOLATION DROP ROW,
  CONSTRAINT valid_depot     EXPECT (depot_id RLIKE '^DEP-[NSEW][0-9]+$')
