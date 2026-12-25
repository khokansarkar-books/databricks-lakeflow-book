# Section 11.4
# Add the SASL options from section 5.2 to both the sink and the readStream before you deploy.
# fleetpulse_alerts pipeline: continuous, real-time mode enabled
from pyspark import pipelines as dp
from pyspark.sql import functions as F

bootstrap = spark.conf.get("kafka_bootstrap")
POSITION = "truck_id STRING, reading_ts TIMESTAMP, lat DOUBLE, lon DOUBLE, speed_kmh DOUBLE"

dp.create_sink("dispatch_alerts", "kafka", {
    "kafka.bootstrap.servers": bootstrap,
    "topic": "dispatch.alerts",
    # plus the SASL options from Chapter 5
})


@dp.update_flow(
    name="late_delivery_alerts",
    target="dispatch_alerts",
    spark_conf={
        "pipelines.trigger": "RealTime",
        "pipelines.trigger.interval": "1 minute",   # checkpoint interval
    },
)
def late_delivery_alerts():
    positions = (
        spark.readStream.format("kafka")
        .option("kafka.bootstrap.servers", bootstrap)
        .option("subscribe", "fleet.positions")
        .load()
        .select(F.from_json(F.col("value").cast("string"), POSITION).alias("p"))
        .select("p.*")
    )
    at_risk = spark.read.table("gold.express_in_transit")

    return (
        positions.join(F.broadcast(at_risk), "truck_id")
        .withWatermark("reading_ts", "15 minutes")
        .groupBy("truck_id", "shipment_id", "promised_by",
                 F.window("reading_ts", "10 minutes", "1 minute"))
        .agg(F.avg("speed_kmh").alias("avg_speed_kmh"),
             F.count("*").alias("readings"))
        .where("avg_speed_kmh < 2 AND readings >= 5")
        .select(
            F.col("shipment_id").alias("key"),
            F.to_json(F.struct(
                F.lit("TRUCK_STOPPED").alias("alert_type"),
                "truck_id", "shipment_id", "promised_by",
                F.col("window.end").alias("observed_until"),
                "avg_speed_kmh", "readings",
            )).alias("value"),
        )
    )
