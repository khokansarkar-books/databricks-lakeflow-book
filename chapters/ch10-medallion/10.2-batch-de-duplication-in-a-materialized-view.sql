-- Mastering Databricks Lakeflow | Section 10.2 De-duplication | Batch de-duplication in a materialized view

CREATE OR REFRESH MATERIALIZED VIEW silver.depot_scans_latest AS
SELECT *
FROM silver.depot_scans
QUALIFY row_number() OVER (PARTITION BY scan_id ORDER BY scan_ts DESC) = 1;
