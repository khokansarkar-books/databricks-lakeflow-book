CREATE OR REFRESH STREAMING TABLE customers_raw
COMMENT 'Salesforce customers as delivered'
AS SELECT *, _metadata.file_path AS source_file, current_timestamp() AS ingested_at
FROM STREAM read_files('/Volumes/${catalog}/landing/salesforce_sim/',
                       format => 'json', fileNamePattern => 'customers_*.json');
