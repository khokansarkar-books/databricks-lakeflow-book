-- Mastering Databricks Lakeflow | Section 10.4 Designing Gold | Failed deliveries by customer

CREATE OR REFRESH MATERIALIZED VIEW gold.failed_deliveries_monthly AS
SELECT c.customer_id, c.name AS customer_name, c.tier,
       date_trunc('MONTH', s.created_at) AS month,
       count(*)                          AS shipments,
       count_if(s.status = 'FAILED')     AS failed,
       CAST(100 * count_if(s.status = 'FAILED') / count(*) AS DECIMAL(5,2)) AS failed_pct
FROM silver.shipments s
JOIN silver.customers c USING (customer_id)
GROUP BY ALL;
