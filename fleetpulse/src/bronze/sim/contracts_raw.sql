CREATE OR REFRESH STREAMING TABLE contracts_raw
COMMENT 'Salesforce contracts as delivered'
AS SELECT *, _metadata.file_path AS source_file, current_timestamp() AS ingested_at
FROM STREAM read_files('/Volumes/${catalog}/landing/salesforce_sim/',
                       format => 'json', fileNamePattern => 'contracts_*.json');
