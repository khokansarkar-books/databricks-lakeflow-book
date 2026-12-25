-- Mastering Databricks Lakeflow | Section 7.6 FleetPulse: The Silver Layer for Fuel, Scans and Telematics | Three silver streaming tables

-- silver/fuel_transactions.sql   (fuel files are the same in every environment)
CREATE OR REFRESH STREAMING TABLE silver.fuel_transactions (
  transaction_id  STRING,
  truck_id        STRING,
  station         STRING,
  litres          DECIMAL(8,1),
  price_per_litre DECIMAL(6,3),
  fuel_cost       DECIMAL(12,2),
  purchased_at    TIMESTAMP,
  source_file     STRING
)
COMMENT 'Typed fuel purchases; quality rules added in Chapter 8'
CLUSTER BY (truck_id)
AS SELECT transaction_id,
          truck_id,
          station,
          CAST(litres AS DECIMAL(8,1))                    AS litres,
          CAST(price_per_litre AS DECIMAL(6,3))           AS price_per_litre,
          CAST(litres * price_per_litre AS DECIMAL(12,2)) AS fuel_cost,
          CAST(purchased_at AS TIMESTAMP)                 AS purchased_at,
          source_file
FROM STREAM bronze.fuel_transactions_raw;

-- silver/depot_scans.sql
CREATE OR REFRESH STREAMING TABLE silver.depot_scans (
  scan_id      STRING,
  shipment_id  STRING,
  scan_type    STRING,
  depot_id     STRING,
  depot_region STRING,
  scan_ts      TIMESTAMP
)
COMMENT 'Parcel scans at depots, typed'
CLUSTER BY (depot_id)
AS SELECT scan_id,
          shipment_id,
          upper(scan_type)            AS scan_type,
          depot_id,
          substring(depot_id, 5, 1)   AS depot_region,
          CAST(scan_ts AS TIMESTAMP)  AS scan_ts
FROM STREAM scans_source;

-- silver/telematics.sql
CREATE OR REFRESH STREAMING TABLE silver.telematics (
  truck_id      STRING,
  reading_ts    TIMESTAMP,
  reading_date  DATE GENERATED ALWAYS AS (CAST(reading_ts AS DATE)),
  lat           DOUBLE,
  lon           DOUBLE,
  speed_kmh     DOUBLE,
  engine_temp_c DOUBLE
)
COMMENT 'Truck readings, typed'
CLUSTER BY (truck_id, reading_date)
AS SELECT truck_id,
          CAST(reading_ts AS TIMESTAMP)    AS reading_ts,
          CAST(lat AS DOUBLE)              AS lat,
          CAST(lon AS DOUBLE)              AS lon,
          CAST(speed_kmh AS DOUBLE)        AS speed_kmh,
          CAST(engine_temp_c AS DOUBLE)    AS engine_temp_c
FROM STREAM telematics_source;
