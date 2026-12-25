-- Mastering Databricks Lakeflow | Section 5.2 Reading Kafka in a Lakeflow Pipeline | In SQL

CREATE OR REFRESH STREAMING TABLE depot_scans_raw
COMMENT 'Depot scan events from Kafka topic depot.scans, unparsed'
AS SELECT
  CAST(key AS STRING)   AS message_key,
  CAST(value AS STRING) AS message_value,
  topic, partition, offset,
  timestamp             AS kafka_timestamp,
  current_timestamp()   AS ingested_at
FROM STREAM read_kafka(
  bootstrapServers => '${kafka_bootstrap}',
  subscribe        => 'depot.scans',
  startingOffsets  => 'earliest',
  `kafka.security.protocol` => 'SASL_SSL',
  `kafka.sasl.mechanism`    => 'PLAIN',
  `kafka.sasl.jaas.config`  => concat(
    'kafkashaded.org.apache.kafka.common.security.plain.PlainLoginModule required ',
    'username="', secret('fleetpulse', 'kafka-user'), '" ',
    'password="', secret('fleetpulse', 'kafka-password'), '";')
);
