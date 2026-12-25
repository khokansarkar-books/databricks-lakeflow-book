-- Mastering Databricks Lakeflow | Section 5.2 Reading Kafka in a Lakeflow Pipeline | A first look at the messages

SELECT
  message_value:scan_id     AS scan_id,
  message_value:scan_type   AS scan_type,
  message_value:depot_id    AS depot_id,
  message_value:scan_ts::timestamp AS scan_ts
FROM fleetpulse_prod.bronze.depot_scans_raw
LIMIT 10;
