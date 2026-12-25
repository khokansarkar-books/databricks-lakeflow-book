-- Mastering Databricks Lakeflow | Section 9.5 FleetPulse: Shipments in Every Environment | Development: AUTO CDC over the change files

-- adapters/sim/shipments.sql
CREATE TEMPORARY VIEW shipment_changes_source AS
SELECT shipment_id, customer_id, truck_id, origin_depot,
       status, op, created_at, change_ts
FROM STREAM bronze.shipment_changes_raw;

CREATE OR REFRESH STREAMING TABLE silver.shipments
COMMENT 'Current state of every shipment';

CREATE FLOW shipments_cdc AS AUTO CDC INTO silver.shipments
FROM STREAM shipment_changes_source
KEYS (shipment_id)
APPLY AS DELETE WHEN op = 'DELETE'
SEQUENCE BY change_ts
COLUMNS * EXCEPT (op)
STORED AS SCD TYPE 1;
