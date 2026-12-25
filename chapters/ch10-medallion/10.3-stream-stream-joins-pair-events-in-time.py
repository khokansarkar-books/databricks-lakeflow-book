# Mastering Databricks Lakeflow | Section 10.3 Joins in Pipelines | Stream-stream joins: pair events in time
# FRAGMENT: part of a larger file. It does not run on its own.

@dp.table(name="silver.shipment_transit")
def shipment_transit():
    scans = spark.readStream.table("silver.depot_scans")
    loads = (scans.where("scan_type = 'LOAD'")
             .withWatermark("scan_ts", "4 days")
             .selectExpr("shipment_id", "depot_id AS from_depot", "scan_ts AS loaded_at"))
    unloads = (scans.where("scan_type = 'UNLOAD'")
               .withWatermark("scan_ts", "4 days")
               .selectExpr("shipment_id AS unload_shipment_id", "depot_id AS to_depot",
                           "scan_ts AS unloaded_at"))
    return loads.join(
        unloads,
        F.expr("""shipment_id = unload_shipment_id
                  AND unloaded_at BETWEEN loaded_at AND loaded_at + INTERVAL 4 DAYS"""),
    ).selectExpr(
        "shipment_id", "from_depot", "to_depot", "loaded_at", "unloaded_at",
        "(unix_timestamp(unloaded_at) - unix_timestamp(loaded_at)) / 3600 AS transit_hours",
    )
