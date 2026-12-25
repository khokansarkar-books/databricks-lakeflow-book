-- Section 9.6
CREATE OR REFRESH MATERIALIZED VIEW gold.on_time_delivery_daily AS
SELECT to_date(s.created_at) AS ship_date,
       count(*) AS shipments,
       count_if(s.status = 'DELIVERED'
                AND s.change_ts <= s.created_at + make_interval(0, 0, 0, 0, c.promised_hours)) AS on_time
FROM silver.shipments s
JOIN silver.contracts c USING (customer_id)
GROUP BY to_date(s.created_at);
