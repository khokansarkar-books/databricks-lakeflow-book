-- Mastering Databricks Lakeflow | Section 4.5 History, Schema Changes, Schedules and Cost | History tracking with SCD type 2

-- The tier each customer has today
SELECT Id, Name, Tier__c
FROM fleetpulse_prod.bronze.customers_raw
WHERE __END_AT IS NULL;
