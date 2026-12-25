CREATE OR REFRESH STREAMING TABLE depot_scans_raw
COMMENT 'Parcel scans at depots, all columns kept as strings'
AS SELECT *, _metadata.file_path AS source_file, current_timestamp() AS ingested_at
FROM STREAM read_files('/Volumes/${catalog}/landing/depot_scans/',
                       format => 'json', inferColumnTypes => false);
