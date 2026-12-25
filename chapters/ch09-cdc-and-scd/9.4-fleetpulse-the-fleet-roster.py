# Mastering Databricks Lakeflow | Section 9.4 AUTO CDC FROM SNAPSHOT | FleetPulse: the fleet roster

import re
from pyspark import pipelines as dp

catalog = spark.conf.get("catalog")
ROSTER_DIR = f"/Volumes/{catalog}/landing/fleet_roster/"


def next_roster_snapshot(latest_version):
    """Return (DataFrame, version) for the oldest roster not yet processed, or None."""
    names = sorted(f.name for f in dbutils.fs.ls(ROSTER_DIR) if f.name.startswith("roster_"))
    for name in names:
        version = int(re.search(r"(\d{8})", name).group(1))   # e.g. 20261102
        if latest_version is None or version > latest_version:
            df = spark.read.option("header", "true").csv(ROSTER_DIR + name)
            return df, version
    return None


dp.create_streaming_table("silver.trucks")

dp.create_auto_cdc_from_snapshot_flow(
    target="silver.trucks",
    source=next_roster_snapshot,
    keys=["truck_id"],
    stored_as_scd_type=2,
)
