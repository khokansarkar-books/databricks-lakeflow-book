-- Answer to exercise 7 in Chapter 6.
CREATE TEMPORARY VIEW contracts_source AS
SELECT contract_id, customer_id, promised_hours, rate_per_km, valid_from
FROM bronze.contracts_raw;
