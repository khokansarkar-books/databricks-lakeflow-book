-- Mastering Databricks Lakeflow | Section 12.3 FleetPulse: The Finance Team's Fuel Report | Building it, step by step
-- FRAGMENT: part of a larger file. It does not run on its own.

SELECT truck_id,
       date_trunc('WEEK', fuel_date) AS week_start,
       sum(fuel_cost)                AS weekly_fuel_cost
FROM fuel_cost_daily
WHERE fuel_date >= date_sub(current_date(), 7 * CAST(:weeks_back AS INT))
GROUP BY truck_id, date_trunc('WEEK', fuel_date)
