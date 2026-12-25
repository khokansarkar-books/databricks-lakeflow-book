# Mastering Databricks Lakeflow | Section 11.5 Sinks: Sending Data Out | Writing to a sink
# FRAGMENT: part of a larger file. It does not run on its own.

@dp.append_flow(name="publish_shipment_events", target="shipment_events_out")
def publish_shipment_events():
    return (
        spark.readStream.option("readChangeFeed", "true").table("silver.shipments")
        .where("_change_type IN ('insert', 'update_postimage')")
        .selectExpr("shipment_id AS key",
                    "to_json(struct(shipment_id, status, change_ts)) AS value")
    )
