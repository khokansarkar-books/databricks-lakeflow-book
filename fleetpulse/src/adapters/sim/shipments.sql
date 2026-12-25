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

-- Status history (section 9.3)
CREATE OR REFRESH STREAMING TABLE silver.shipment_status_history;

CREATE FLOW shipment_history_cdc AS AUTO CDC INTO silver.shipment_status_history
FROM STREAM shipment_changes_source
KEYS (shipment_id)
SEQUENCE BY change_ts
COLUMNS shipment_id, customer_id, truck_id, status
STORED AS SCD TYPE 2;
