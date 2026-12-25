"""Reads quality rules from ops.quality_rules (section 8.3)."""
from pyspark.sql import SparkSession


def rules_for(dataset: str, action: str) -> dict:
    spark = SparkSession.getActiveSession()   # modules do not get `spark` automatically
    rows = (
        spark.read.table("ops.quality_rules")
        .where(f"dataset = '{dataset}' AND action = '{action}'")
        .collect()
    )
    return {r.rule_name: r.condition for r in rows}
