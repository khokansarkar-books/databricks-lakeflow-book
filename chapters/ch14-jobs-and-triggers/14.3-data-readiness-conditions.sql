-- Mastering Databricks Lakeflow | Section 14.3 Triggers | Data readiness conditions
-- FRAGMENT: part of a larger file. It does not run on its own.

SELECT count(*) > 0
FROM fleetpulse_prod.silver.shipments
WHERE to_date(created_at) = current_date()
