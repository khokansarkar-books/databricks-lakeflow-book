-- Mastering Databricks Lakeflow | Section 14.5 FleetPulse: The Main Orchestration Job | The reconciliation check

-- src/checks/reconcile_gold.sql
SELECT assert_true(
  (SELECT sum(shipments) FROM IDENTIFIER(:catalog || '.gold.failed_deliveries_monthly'))
  = (SELECT count(*)     FROM IDENTIFIER(:catalog || '.silver.shipments')),
  'Gold shipment total does not match silver'
);
