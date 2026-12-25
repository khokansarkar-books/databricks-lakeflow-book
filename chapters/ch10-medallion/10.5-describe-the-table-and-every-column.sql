-- Mastering Databricks Lakeflow | Section 10.5 Publishing Gold for Analysts | Describe the table and every column
-- FRAGMENT: part of a larger file. It does not run on its own.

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
AS SELECT ...;
