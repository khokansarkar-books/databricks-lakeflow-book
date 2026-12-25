-- Mastering Databricks Lakeflow | Section 6.6 FleetPulse: Source Adapters and the First Silver Tables | The adapter pattern

-- adapters/live/customers_source.sql
CREATE TEMPORARY VIEW customers_source AS
SELECT Id        AS customer_id,
       Name      AS name,
       Region__c AS region,
       Tier__c   AS tier
FROM bronze.customers_raw
WHERE __END_AT IS NULL;
