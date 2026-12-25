-- Mastering Databricks Lakeflow | Section 8.6 FleetPulse: Quality Rules for Fuel, Scans and Telematics | Fuel: routed through the quarantine view

CREATE OR REFRESH STREAMING TABLE silver.fuel_transactions (
  transaction_id  STRING,
  truck_id        STRING,
  station         STRING,
  litres          DECIMAL(8,1),
  price_per_litre DECIMAL(6,3),
  fuel_cost       DECIMAL(12,2),
  purchased_at    TIMESTAMP,
  source_file     STRING,
  CONSTRAINT plausible_price EXPECT (price_per_litre BETWEEN 0.5 AND 5.0)
)
COMMENT 'Valid fuel purchases; invalid rows go to ops.fuel_transactions_quarantine'
CLUSTER BY (truck_id)
AS SELECT transaction_id, truck_id, station,
          CAST(litres AS DECIMAL(8,1))                    AS litres,
          CAST(price_per_litre AS DECIMAL(6,3))           AS price_per_litre,
          CAST(litres * price_per_litre AS DECIMAL(12,2)) AS fuel_cost,
          CAST(purchased_at AS TIMESTAMP)                 AS purchased_at,
          source_file
FROM STREAM fuel_checked
WHERE quarantine_reason IS NULL;
