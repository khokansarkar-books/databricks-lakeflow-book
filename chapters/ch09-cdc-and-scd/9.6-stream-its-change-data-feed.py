# Mastering Databricks Lakeflow | Section 9.6 Reading AUTO CDC Tables Downstream | 2. Stream its change data feed
# FRAGMENT: part of a larger file. It does not run on its own.

@dp.table(name="silver.shipment_events")
def shipment_events():
    return (
        spark.readStream.option("readChangeFeed", "true")
        .table("silver.shipments")
        .where("_change_type IN ('insert', 'update_postimage')")
    )
