CREATE OR REFRESH STREAMING TABLE telematics_raw
COMMENT 'Truck GPS and engine readings, all columns kept as strings'
AS SELECT *, _metadata.file_path AS source_file, current_timestamp() AS ingested_at
FROM STREAM read_files('/Volumes/${catalog}/landing/telematics/',
                       format => 'json', inferColumnTypes => false);
