-- Mastering Databricks Lakeflow | Section 9.4 AUTO CDC FROM SNAPSHOT | Things to know

-- Each file holds the full trailer list for one depot
CREATE OR REFRESH STREAMING TABLE silver.depot_trailers
FLOW REPLACE USING (depot_id) SEQUENCE BY snapshot_ts BY NAME
SELECT depot_id, trailer_id, status, snapshot_ts
FROM STREAM(bronze.depot_trailer_snapshots);
