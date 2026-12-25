CREATE OR REFRESH STREAMING TABLE shipment_changes_raw
COMMENT 'Insert and update records for shipments, one row per change'
AS SELECT *, _metadata.file_path AS source_file, current_timestamp() AS ingested_at
FROM STREAM read_files('/Volumes/${catalog}/landing/transport_cdc/',
                       format => 'json',
                       schemaHints => 'change_ts TIMESTAMP, created_at TIMESTAMP');
