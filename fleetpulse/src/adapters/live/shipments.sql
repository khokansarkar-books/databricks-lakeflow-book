CREATE OR REFRESH MATERIALIZED VIEW silver.shipments
COMMENT 'Current state of every shipment, merged by the SQL Server connector'
AS SELECT shipment_id, customer_id, truck_id, origin_depot,
          status, created_at, last_modified AS change_ts
FROM bronze.shipments;

-- History from the connector's SCD type 2 copy of dbo.shipments (section 9.5).
-- The book describes this view but does not print it.
CREATE OR REFRESH MATERIALIZED VIEW silver.shipment_status_history
COMMENT 'Shipment status timeline from the SQL Server connector'
AS SELECT shipment_id, customer_id, truck_id, status, __START_AT, __END_AT
FROM bronze.shipments_history;
