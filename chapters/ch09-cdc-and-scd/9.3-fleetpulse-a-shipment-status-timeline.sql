-- Mastering Databricks Lakeflow | Section 9.3 SCD Type 2: Keeping History | FleetPulse: a shipment status timeline

CREATE OR REFRESH STREAMING TABLE silver.shipment_status_history;

CREATE FLOW shipment_history_cdc AS AUTO CDC INTO silver.shipment_status_history
FROM STREAM shipment_changes_source
KEYS (shipment_id)
SEQUENCE BY change_ts
COLUMNS shipment_id, customer_id, truck_id, status
STORED AS SCD TYPE 2;
