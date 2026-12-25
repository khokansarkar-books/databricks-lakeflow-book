-- Reads the table Zerobus Ingest writes to (section 5.4). The book names this adapter but does not print it.
CREATE TEMPORARY VIEW telematics_source AS
SELECT truck_id, reading_ts, lat, lon, speed_kmh, engine_temp_c
FROM STREAM bronze.telematics_raw;
