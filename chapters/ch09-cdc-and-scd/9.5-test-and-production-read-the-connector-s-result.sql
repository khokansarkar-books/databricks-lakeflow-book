-- Mastering Databricks Lakeflow | Section 9.5 FleetPulse: Shipments in Every Environment | Test and production: read the connector's result

-- adapters/live/shipments.sql
CREATE OR REFRESH MATERIALIZED VIEW silver.shipments
COMMENT 'Current state of every shipment, merged by the SQL Server connector'
AS SELECT shipment_id, customer_id, truck_id, origin_depot,
          status, created_at, last_modified AS change_ts
FROM bronze.shipments;
