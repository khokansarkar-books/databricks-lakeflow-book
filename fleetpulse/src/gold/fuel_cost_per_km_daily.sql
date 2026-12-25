-- Section 10.4, with its invariant
CREATE OR REFRESH MATERIALIZED VIEW gold.fuel_cost_per_km_daily (
  CONSTRAINT plausible_cost_per_km EXPECT (cost_per_km BETWEEN 0 AND 10) ON VIOLATION FAIL UPDATE
)
COMMENT 'Fuel cost per km for each truck and day. Days without telematics are excluded.'
AS
WITH fuel AS (
  SELECT truck_id, to_date(purchased_at) AS fuel_date,
         sum(fuel_cost) AS fuel_cost, sum(litres) AS litres
  FROM silver.fuel_transactions
  GROUP BY truck_id, to_date(purchased_at)
)
SELECT f.truck_id, f.fuel_date, f.fuel_cost, f.litres, d.km_driven,
       CAST(f.fuel_cost / nullif(d.km_driven, 0) AS DECIMAL(10,3)) AS cost_per_km
FROM fuel f
JOIN silver.truck_distance_daily d
  ON d.truck_id = f.truck_id AND d.reading_date = f.fuel_date;
