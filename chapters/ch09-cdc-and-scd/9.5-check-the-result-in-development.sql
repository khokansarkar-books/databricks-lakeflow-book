-- Mastering Databricks Lakeflow | Section 9.5 FleetPulse: Shipments in Every Environment | Check the result in development

SELECT status, count(*) AS shipments
FROM fleetpulse_dev.silver.shipments
GROUP BY status;
