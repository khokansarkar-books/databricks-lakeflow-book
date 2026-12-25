# Section 7.6 in Python, with rules from ops.quality_rules (sections 8.3 and 8.6).
# Run setup/02_ops_tables.sql first, or this pipeline has no rules to read.
from pyspark import pipelines as dp
from pyspark.sql import functions as F

from utilities.quality import rules_for

SCHEMA = """
  truck_id      STRING,
  reading_ts    TIMESTAMP,
  reading_date  DATE GENERATED ALWAYS AS (CAST(reading_ts AS DATE)),
  lat           DOUBLE,
  lon           DOUBLE,
  speed_kmh     DOUBLE,
  engine_temp_c DOUBLE
"""


@dp.table(
    name="silver.telematics",
    comment="Truck readings, typed and checked",
    schema=SCHEMA,
    cluster_by=["truck_id", "reading_date"],
)
@dp.expect_all_or_drop(rules_for("silver.telematics", "drop"))
@dp.expect_all(rules_for("silver.telematics", "warn"))
def telematics():
    return spark.readStream.table("telematics_source").select(
        "truck_id",
        F.col("reading_ts").cast("timestamp").alias("reading_ts"),
        F.col("lat").cast("double").alias("lat"),
        F.col("lon").cast("double").alias("lon"),
        F.col("speed_kmh").cast("double").alias("speed_kmh"),
        F.col("engine_temp_c").cast("double").alias("engine_temp_c"),
    )
