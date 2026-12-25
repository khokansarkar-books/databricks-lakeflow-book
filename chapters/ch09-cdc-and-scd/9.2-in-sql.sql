-- Mastering Databricks Lakeflow | Section 9.2 AUTO CDC: Keys, Sequencing, Deletes and Columns | In SQL

-- 1. Declare the target, with no AS SELECT
CREATE OR REFRESH STREAMING TABLE silver.shipments;

-- 2. Apply the change feed into it
CREATE FLOW shipments_cdc AS AUTO CDC INTO silver.shipments
FROM STREAM shipment_changes_source
KEYS (shipment_id)
APPLY AS DELETE WHEN op = 'DELETE'
SEQUENCE BY change_ts
COLUMNS * EXCEPT (op, source_file, ingested_at, _rescued_data)
STORED AS SCD TYPE 1;
