-- Section 14.5. The printed version names fleetpulse_prod; here the job passes :catalog,
-- so the check always reads the environment it runs in.
SELECT assert_true(
  (SELECT sum(shipments) FROM IDENTIFIER(:catalog || '.gold.failed_deliveries_monthly'))
  = (SELECT count(*)     FROM IDENTIFIER(:catalog || '.silver.shipments')),
  'Gold shipment total does not match silver'
);
