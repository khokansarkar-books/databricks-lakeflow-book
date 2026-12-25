-- Mastering Databricks Lakeflow | Section 5.3 Kinesis, Event Hubs and Pub/Sub | Azure Event Hubs
-- FRAGMENT: part of a larger file. It does not run on its own.

FROM STREAM read_kafka(
  bootstrapServers => 'fleetpulse-ns.servicebus.windows.net:9093',
  subscribe        => 'depot-scans',
  `kafka.security.protocol` => 'SASL_SSL',
  `kafka.sasl.mechanism`    => 'PLAIN',
  `kafka.sasl.jaas.config`  => concat(
    'kafkashaded.org.apache.kafka.common.security.plain.PlainLoginModule required ',
    'username="$ConnectionString" password="',
    secret('fleetpulse', 'eventhubs-connection-string'), '";')
)
