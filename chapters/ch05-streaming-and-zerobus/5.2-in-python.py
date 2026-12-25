# Mastering Databricks Lakeflow | Section 5.2 Reading Kafka in a Lakeflow Pipeline | In Python

from pyspark import pipelines as dp
from pyspark.sql import functions as F

bootstrap = spark.conf.get("kafka_bootstrap")
user = dbutils.secrets.get("fleetpulse", "kafka-user")
password = dbutils.secrets.get("fleetpulse", "kafka-password")
jaas = (
    "kafkashaded.org.apache.kafka.common.security.plain.PlainLoginModule required "
    f'username="{user}" password="{password}";'
)


@dp.table(name="depot_scans_raw", comment="Depot scan events from Kafka, unparsed")
def depot_scans_raw():
    return (
        spark.readStream.format("kafka")
        .option("kafka.bootstrap.servers", bootstrap)
        .option("subscribe", "depot.scans")
        .option("startingOffsets", "earliest")
        .option("kafka.security.protocol", "SASL_SSL")
        .option("kafka.sasl.mechanism", "PLAIN")
        .option("kafka.sasl.jaas.config", jaas)
        .load()
        .select(
            F.col("key").cast("string").alias("message_key"),
            F.col("value").cast("string").alias("message_value"),
            "topic", "partition", "offset",
            F.col("timestamp").alias("kafka_timestamp"),
            F.current_timestamp().alias("ingested_at"),
        )
    )
