-- Answer to exercise 7 in Chapter 6.
-- Id, AccountId and StartDate are standard Salesforce Contract fields.
-- Promised_Hours__c and Rate_Per_Km__c are example custom fields: use your org's names.
CREATE TEMPORARY VIEW contracts_source AS
SELECT Id                AS contract_id,
       AccountId         AS customer_id,
       Promised_Hours__c AS promised_hours,
       Rate_Per_Km__c    AS rate_per_km,
       StartDate         AS valid_from
FROM bronze.contracts_raw;
