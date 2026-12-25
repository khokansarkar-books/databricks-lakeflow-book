# Mastering Databricks Lakeflow | Section 7.3 Python Essentials | Where Python earns its place: generating tables
# FRAGMENT: part of a larger file. It does not run on its own.

REGIONS = {"north": "N", "south": "S", "east": "E", "west": "W"}


def make_region_view(region, code):
    @dp.materialized_view(name=f"gold.depot_activity_{region}")
    def region_view():
        return (
            spark.read.table("silver.depot_scans")
            .where(F.substring("depot_id", 5, 1) == code)
            .groupBy("depot_id", F.to_date("scan_ts").alias("scan_date"), "scan_type")
            .count()
        )


for region, code in REGIONS.items():
    make_region_view(region, code)
