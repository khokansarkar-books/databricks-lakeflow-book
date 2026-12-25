CREATE OR REFRESH MATERIALIZED VIEW silver.contracts
COMMENT 'Customer contracts with promised delivery hours'
AS SELECT c.contract_id,
          c.customer_id,
          CAST(c.promised_hours AS INT)          AS promised_hours,
          CAST(c.rate_per_km AS DECIMAL(6,2))    AS rate_per_km,
          CAST(c.valid_from AS DATE)             AS valid_from
FROM contracts_source c;
