# Mastering Databricks Lakeflow | Section 15.2 Passing Values Between Tasks | Setting a value

# Task: check_month_end
import datetime

today = datetime.date.fromisoformat(dbutils.widgets.get("start_date"))
is_month_end = (today + datetime.timedelta(days=1)).day == 1

dbutils.jobs.taskValues.set(key="is_month_end", value=str(is_month_end).lower())

regions = [r["region"] for r in spark.sql("""
    SELECT DISTINCT depot_region AS region
    FROM fleetpulse_prod.silver.depot_scans
    WHERE to_date(scan_ts) = current_date()
""").collect()]
dbutils.jobs.taskValues.set(key="active_regions", value=regions)
