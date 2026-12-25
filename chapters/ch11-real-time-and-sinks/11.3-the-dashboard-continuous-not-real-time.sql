-- Mastering Databricks Lakeflow | Section 11.3 FleetPulse: The Inputs to the Alert | The dashboard: continuous, not real-time

-- fleetpulse_live pipeline (continuous mode)
CREATE OR REFRESH STREAMING TABLE silver.truck_positions_live
COMMENT 'Typed truck readings for the live dispatch map, seconds behind the trucks'
AS SELECT truck_id,
          CAST(reading_ts AS TIMESTAMP) AS reading_ts,
          CAST(lat AS DOUBLE)           AS lat,
          CAST(lon AS DOUBLE)           AS lon,
          CAST(speed_kmh AS DOUBLE)     AS speed_kmh
FROM STREAM bronze.telematics_raw
WHERE lat IS NOT NULL;
