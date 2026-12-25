-- Mastering Databricks Lakeflow | Section 3.6 FleetPulse: Bronze Tables for Every File Source | Run and check

SELECT 'fuel_transactions_raw' AS table_name, count(*) AS row_count FROM fleetpulse_dev.bronze.fuel_transactions_raw
UNION ALL SELECT 'customers_raw',        count(*) FROM fleetpulse_dev.bronze.customers_raw
UNION ALL SELECT 'contracts_raw',        count(*) FROM fleetpulse_dev.bronze.contracts_raw
UNION ALL SELECT 'shipment_changes_raw', count(*) FROM fleetpulse_dev.bronze.shipment_changes_raw
UNION ALL SELECT 'depot_scans_raw',      count(*) FROM fleetpulse_dev.bronze.depot_scans_raw
UNION ALL SELECT 'telematics_raw',       count(*) FROM fleetpulse_dev.bronze.telematics_raw;
