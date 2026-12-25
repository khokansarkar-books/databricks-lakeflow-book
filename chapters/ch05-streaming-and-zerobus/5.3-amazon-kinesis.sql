-- Mastering Databricks Lakeflow | Section 5.3 Kinesis, Event Hubs and Pub/Sub | Amazon Kinesis

CREATE OR REFRESH STREAMING TABLE vehicle_alerts_raw AS
SELECT CAST(data AS STRING) AS message_value, partitionKey, sequenceNumber,
       approximateArrivalTimestamp, current_timestamp() AS ingested_at
FROM STREAM read_kinesis(
  streamName      => 'fleet-vehicle-alerts',
  region          => 'eu-west-1',
  initialPosition => 'earliest'
);
