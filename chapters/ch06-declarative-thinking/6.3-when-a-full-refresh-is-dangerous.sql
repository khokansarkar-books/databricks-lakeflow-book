-- Mastering Databricks Lakeflow | Section 6.3 Streaming Tables in Depth | When a full refresh is dangerous
-- FRAGMENT: part of a larger file. It does not run on its own.

CREATE OR REFRESH STREAMING TABLE depot_scans_raw
TBLPROPERTIES ('pipelines.reset.allowed' = 'false')
AS SELECT ...
