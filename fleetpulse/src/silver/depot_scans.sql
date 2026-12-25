-- Section 7.6, with the quality rules from section 8.6.
CREATE OR REFRESH STREAMING TABLE silver.depot_scans (
  scan_id      STRING,
  shipment_id  STRING,
  scan_type    STRING,
  depot_id     STRING,
  depot_region STRING,
  scan_ts      TIMESTAMP,
  CONSTRAINT has_scan_id     EXPECT (scan_id IS NOT NULL)                ON VIOLATION DROP ROW,
  CONSTRAINT known_scan_type EXPECT (scan_type IN ('LOAD', 'UNLOAD'))    ON VIOLATION DROP ROW,
  CONSTRAINT valid_depot     EXPECT (depot_id RLIKE '^DEP-[NSEW][0-9]+$')
)
COMMENT 'Parcel scans at depots, typed and checked'
CLUSTER BY (depot_id)
AS SELECT scan_id,
          shipment_id,
          upper(scan_type)            AS scan_type,
          depot_id,
          substring(depot_id, 5, 1)   AS depot_region,
          CAST(scan_ts AS TIMESTAMP)  AS scan_ts
FROM STREAM scans_source;
