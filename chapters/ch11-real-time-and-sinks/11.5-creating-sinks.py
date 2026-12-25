# Mastering Databricks Lakeflow | Section 11.5 Sinks: Sending Data Out | Creating sinks
# FRAGMENT: part of a larger file. It does not run on its own.

# A Delta table outside the pipeline's ownership, for example a partner share
dp.create_sink(
    name="partner_delivery_feed",
    format="delta",
    options={"tableName": "fleetpulse_prod.share.partner_deliveries"},  # fully qualified
)

# A Kafka topic, here authenticated with a Unity Catalog service credential
dp.create_sink(
    name="shipment_events_out",
    format="kafka",
    options={
        "databricks.serviceCredential": "fleetpulse-msk",
        "kafka.bootstrap.servers": "<brokers>",
        "topic": "tms.shipment_events",
    },
)
