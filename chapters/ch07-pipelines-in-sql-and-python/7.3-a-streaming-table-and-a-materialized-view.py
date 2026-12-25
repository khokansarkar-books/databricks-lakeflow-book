# Mastering Databricks Lakeflow | Section 7.3 Python Essentials | A streaming table and a materialized view

from pyspark import pipelines as dp
from pyspark.sql import functions as F


@dp.table(name="silver.fuel_transactions", comment="Typed, de-duplicated fuel purchases")
def fuel_transactions():
    return (
        spark.readStream.table("bronze.fuel_transactions_raw")
        .select(
            "transaction_id", "truck_id", "station",
            F.col("litres").cast("decimal(8,1)").alias("litres"),
            F.col("price_per_litre").cast("decimal(6,3)").alias("price_per_litre"),
            F.col("purchased_at").cast("timestamp").alias("purchased_at"),
        )
    )


@dp.materialized_view(name="gold.fuel_cost_daily")
def fuel_cost_daily():
    return (
        spark.read.table("silver.fuel_transactions")
        .groupBy("truck_id", F.to_date("purchased_at").alias("fuel_date"))
        .agg(F.sum(F.col("litres") * F.col("price_per_litre")).alias("fuel_cost"))
    )
