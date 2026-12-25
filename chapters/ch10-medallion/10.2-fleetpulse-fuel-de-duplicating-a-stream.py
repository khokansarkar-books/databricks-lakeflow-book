# Mastering Databricks Lakeflow | Section 10.2 De-duplication | FleetPulse fuel: de-duplicating a stream

# silver/fuel_transactions.py  (replaces silver/fuel_transactions.sql)
from pyspark import pipelines as dp
from pyspark.sql import functions as F


@dp.table(
    name="silver.fuel_transactions",
    comment="Valid, de-duplicated fuel purchases",
    cluster_by=["truck_id"],
)
@dp.expect("plausible_price", "price_per_litre BETWEEN 0.5 AND 5.0")
def fuel_transactions():
    return (
        spark.readStream.table("fuel_checked")
        .where("quarantine_reason IS NULL")
        .select(
            "transaction_id", "truck_id", "station",
            F.col("litres").cast("decimal(8,1)").alias("litres"),
            F.col("price_per_litre").cast("decimal(6,3)").alias("price_per_litre"),
            (F.col("litres") * F.col("price_per_litre")).cast("decimal(12,2)").alias("fuel_cost"),
            F.col("purchased_at").cast("timestamp").alias("purchased_at"),
            "source_file",
        )
        .withWatermark("purchased_at", "3 days")
        .dropDuplicatesWithinWatermark(["transaction_id"])
    )
