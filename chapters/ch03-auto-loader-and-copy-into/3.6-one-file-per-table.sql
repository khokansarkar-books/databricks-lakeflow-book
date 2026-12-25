-- Mastering Databricks Lakeflow | Section 3.6 FleetPulse: Bronze Tables for Every File Source | One file per table

-- customers_raw.sql  (simulated Salesforce; replaced in Chapter 4)
CREATE OR REFRESH STREAMING TABLE customers_raw
COMMENT 'Salesforce customers as delivered'
AS SELECT *, _metadata.file_path AS source_file, current_timestamp() AS ingested_at
FROM STREAM read_files('/Volumes/${catalog}/landing/salesforce_sim/',
                       format => 'json', fileNamePattern => 'customers_*.json');

-- contracts_raw.sql  (simulated Salesforce; replaced in Chapter 4)
CREATE OR REFRESH STREAMING TABLE contracts_raw
COMMENT 'Salesforce contracts as delivered'
AS SELECT *, _metadata.file_path AS source_file, current_timestamp() AS ingested_at
FROM STREAM read_files('/Volumes/${catalog}/landing/salesforce_sim/',
                       format => 'json', fileNamePattern => 'contracts_*.json');

-- shipment_changes_raw.sql  (simulated SQL Server CDC; replaced in Chapter 4)
CREATE OR REFRESH STREAMING TABLE shipment_changes_raw
COMMENT 'Insert and update records for shipments, one row per change'
AS SELECT *, _metadata.file_path AS source_file, current_timestamp() AS ingested_at
FROM STREAM read_files('/Volumes/${catalog}/landing/transport_cdc/',
                       format => 'json',
                       schemaHints => 'change_ts TIMESTAMP, created_at TIMESTAMP');

-- depot_scans_raw.sql  (simulated Kafka; replaced in Chapter 5)
CREATE OR REFRESH STREAMING TABLE depot_scans_raw
COMMENT 'Parcel scans at depots, all columns kept as strings'
AS SELECT *, _metadata.file_path AS source_file, current_timestamp() AS ingested_at
FROM STREAM read_files('/Volumes/${catalog}/landing/depot_scans/',
                       format => 'json', inferColumnTypes => false);

-- telematics_raw.sql  (simulated Zerobus; replaced in Chapter 5)
CREATE OR REFRESH STREAMING TABLE telematics_raw
COMMENT 'Truck GPS and engine readings, all columns kept as strings'
AS SELECT *, _metadata.file_path AS source_file, current_timestamp() AS ingested_at
FROM STREAM read_files('/Volumes/${catalog}/landing/telematics/',
                       format => 'json', inferColumnTypes => false);
