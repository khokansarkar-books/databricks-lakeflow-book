# Mastering Databricks Lakeflow | Section 3.2 Your First Bronze Streaming Table | Or write it in Python

from pyspark import pipelines as dp
from pyspark.sql import functions as F

catalog = spark.conf.get("catalog")


@dp.table(
    name="fuel_transactions_raw",
    comment="Fuel-card purchases exactly as delivered by the provider",
)
def fuel_transactions_raw():
    return (
        spark.readStream.format("cloudFiles")
        .option("cloudFiles.format", "csv")
        .option("header", "true")
        .load(f"/Volumes/{catalog}/landing/fuel_cards/")
        .select(
            "*",
            F.col("_metadata.file_path").alias("source_file"),
            F.current_timestamp().alias("ingested_at"),
        )
    )
