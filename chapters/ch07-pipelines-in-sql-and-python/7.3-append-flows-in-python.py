# Mastering Databricks Lakeflow | Section 7.3 Python Essentials | Append flows in Python
# FRAGMENT: part of a larger file. It does not run on its own.

dp.create_streaming_table("silver.depot_scans_all")


@dp.append_flow(target="silver.depot_scans_all")
def scans_north():
    return spark.readStream.table("bronze.depot_scans_north_raw")


@dp.append_flow(target="silver.depot_scans_all")
def scans_south():
    return spark.readStream.table("bronze.depot_scans_south_raw")
