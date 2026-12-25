-- Mastering Databricks Lakeflow | Section 18.2 The Pipeline Event Log | Publish the log where you can use it

CREATE OR REPLACE VIEW ops.pipeline_events AS
SELECT * FROM ops.ingest_event_log
UNION ALL
SELECT * FROM ops.transform_event_log;

GRANT SELECT ON VIEW ops.pipeline_events TO `fleetpulse-oncall`;
