-- Section 10.3
CREATE OR REFRESH STREAMING TABLE silver.depot_scans_enriched AS
SELECT d.*, s.customer_id, s.truck_id
FROM STREAM silver.depot_scans d
LEFT JOIN silver.shipments s USING (shipment_id);
