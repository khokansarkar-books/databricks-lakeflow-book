-- Mastering Databricks Lakeflow | Section 20.3 Protecting Rows and Columns | Option 1: on the table, in the pipeline
-- FRAGMENT: part of a larger file. It does not run on its own.

CREATE OR REFRESH MATERIALIZED VIEW gold.on_time_delivery_by_region (
  region       STRING,
  delivery_day DATE,
  shipments    BIGINT,
  on_time_pct  DECIMAL(5,2)
)
WITH ROW FILTER ${catalog}.governance.region_filter ON (region)
AS SELECT ...;

CREATE OR REFRESH MATERIALIZED VIEW gold.customer_contacts (
  customer_id STRING,
  name        STRING,
  phone       STRING MASK ${catalog}.governance.mask_contact
)
-- Production only: the Salesforce Account object carries Phone; the sample data does not
AS SELECT Id AS customer_id, Name AS name, Phone AS phone
   FROM bronze.customers_raw          -- SCD type 2 from the connector (Chapter 4)
   WHERE __END_AT IS NULL;
