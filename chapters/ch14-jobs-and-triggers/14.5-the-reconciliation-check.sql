-- Mastering Databricks Lakeflow | Section 14.5 FleetPulse: The Main Orchestration Job | The reconciliation check

-- src/checks/reconcile_gold.sql
SELECT assert_true(
  (SELECT sum(shipments) FROM fleetpulse_prod.gold.failed_deliveries_monthly)
  = (SELECT count(*)     FROM fleetpulse_prod.silver.shipments),
  'Gold shipment total does not match silver'
);
