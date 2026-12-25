-- Sections 10.4 and 10.5
CREATE OR REFRESH MATERIALIZED VIEW gold.failed_deliveries_monthly (
  customer_id   STRING        COMMENT 'FleetPulse customer ID',
  customer_name STRING        COMMENT 'Customer name from Salesforce',
  tier          STRING        COMMENT 'Service tier: Standard, Priority or Express',
  month         TIMESTAMP     COMMENT 'First day of the month the shipments were created',
  shipments     BIGINT        COMMENT 'Shipments created in the month',
  failed        BIGINT        COMMENT 'Shipments whose final status is FAILED',
  failed_pct    DECIMAL(5,2)  COMMENT 'failed / shipments x 100',
  CONSTRAINT failed_not_above_total EXPECT (failed <= shipments) ON VIOLATION FAIL UPDATE
)
COMMENT 'Failed deliveries per customer per month. Owner: analytics engineering. Refreshed hourly.'
TBLPROPERTIES ('quality' = 'gold')
AS
SELECT c.customer_id, c.name AS customer_name, c.tier,
       date_trunc('MONTH', s.created_at) AS month,
       count(*)                          AS shipments,
       count_if(s.status = 'FAILED')     AS failed,
       CAST(100 * count_if(s.status = 'FAILED') / count(*) AS DECIMAL(5,2)) AS failed_pct
FROM silver.shipments s
JOIN silver.customers c USING (customer_id)
GROUP BY ALL;
