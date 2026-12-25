-- Section 17.3, with the catalog as a parameter so it also runs in development.
SELECT assert_true((SELECT count(*) FROM IDENTIFIER(:catalog || '.silver.fuel_transactions')) = 416,
                   'silver.fuel_transactions should have 416 rows');
SELECT assert_true((SELECT count(*) FROM IDENTIFIER(:catalog || '.ops.fuel_transactions_quarantine')) = 3,
                   'quarantine should have 3 rows');
SELECT assert_true((SELECT count(*) FROM IDENTIFIER(:catalog || '.silver.shipments')) = 2100,
                   'silver.shipments should have 2100 rows');
