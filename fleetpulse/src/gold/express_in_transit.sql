-- Section 11.3. Empty with the sample data, where every shipment has finished.
CREATE OR REFRESH MATERIALIZED VIEW gold.express_in_transit
COMMENT 'Express shipments not yet delivered, with their promised arrival time'
AS SELECT s.shipment_id,
          s.truck_id,
          s.customer_id,
          s.created_at + make_interval(0, 0, 0, 0, c.promised_hours) AS promised_by
FROM silver.shipments s
JOIN silver.contracts  c USING (customer_id)
JOIN silver.customers  k USING (customer_id)
WHERE k.tier = 'Express'
  AND s.status NOT IN ('DELIVERED', 'FAILED');
