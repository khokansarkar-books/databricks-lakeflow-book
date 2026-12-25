# Mastering Databricks Lakeflow | Section 8.3 Managing Many Rules | Grouped expectations in Python
# FRAGMENT: part of a larger file. It does not run on its own.

TELEMATICS_DROP = {
    "has_truck_id":   "truck_id IS NOT NULL",
    "has_timestamp":  "reading_ts IS NOT NULL",
}
TELEMATICS_WARN = {
    "has_position":   "lat IS NOT NULL AND lon IS NOT NULL",
    "speed_in_range": "speed_kmh BETWEEN 0 AND 140",
    "engine_temp_ok": "engine_temp_c BETWEEN 60 AND 120",
}


@dp.table(name="silver.telematics")
@dp.expect_all_or_drop(TELEMATICS_DROP)
@dp.expect_all(TELEMATICS_WARN)
def telematics():
    return ...
