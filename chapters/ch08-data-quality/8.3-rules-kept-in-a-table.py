# Mastering Databricks Lakeflow | Section 8.3 Managing Many Rules | Rules kept in a table

# utilities/quality.py
from pyspark.sql import SparkSession


def rules_for(dataset: str, action: str) -> dict:
    spark = SparkSession.getActiveSession()   # modules do not get `spark` automatically
    rows = (
        spark.read.table("ops.quality_rules")
        .where(f"dataset = '{dataset}' AND action = '{action}'")
        .collect()
    )
    return {r.rule_name: r.condition for r in rows}
