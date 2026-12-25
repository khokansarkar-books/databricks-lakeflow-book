-- Mastering Databricks Lakeflow | Appendix B: Pipeline Syntax Cheat Sheet | Ingestion

-- Auto Loader
CREATE OR REFRESH STREAMING TABLE bronze.files_raw AS
SELECT *, _metadata.file_path AS source_file
FROM STREAM read_files('/Volumes/cat/landing/files/', format => 'csv', header => true);

-- Kafka
CREATE OR REFRESH STREAMING TABLE bronze.events_raw AS
SELECT CAST(value AS STRING) AS message_value, timestamp
FROM STREAM read_kafka(bootstrapServers => '${kafka_bootstrap}', subscribe => 'topic');
