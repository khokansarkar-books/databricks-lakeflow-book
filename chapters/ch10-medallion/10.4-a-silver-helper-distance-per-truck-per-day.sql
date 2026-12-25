-- Mastering Databricks Lakeflow | Section 10.4 Designing Gold | A silver helper: distance per truck per day

CREATE OR REFRESH MATERIALIZED VIEW silver.truck_distance_daily AS
WITH steps AS (
  SELECT truck_id, reading_date, lat, lon,
         lag(lat) OVER (PARTITION BY truck_id, reading_date ORDER BY reading_ts) AS prev_lat,
         lag(lon) OVER (PARTITION BY truck_id, reading_date ORDER BY reading_ts) AS prev_lon
  FROM silver.telematics
  WHERE lat IS NOT NULL AND lon IS NOT NULL
)
SELECT truck_id, reading_date,
       CAST(sum(2 * 6371 * asin(sqrt(
         pow(sin(radians(lat - prev_lat) / 2), 2) +
         cos(radians(prev_lat)) * cos(radians(lat)) *
         pow(sin(radians(lon - prev_lon) / 2), 2)))) AS DECIMAL(10,2)) AS km_driven
FROM steps
WHERE prev_lat IS NOT NULL
GROUP BY truck_id, reading_date;
