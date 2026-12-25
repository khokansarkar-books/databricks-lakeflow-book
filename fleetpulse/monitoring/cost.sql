-- Section 19.1: daily list cost per pipeline
WITH pipelines AS (
  SELECT workspace_id, pipeline_id, name
  FROM system.lakeflow.pipelines
  QUALIFY row_number() OVER (PARTITION BY workspace_id, pipeline_id ORDER BY change_time DESC) = 1
)
SELECT u.usage_date,
       p.name                AS pipeline,
       u.sku_name,
       sum(u.usage_quantity) AS dbus,
       round(sum(u.usage_quantity * lp.pricing.effective_list.default), 2) AS list_cost
FROM system.billing.usage u
JOIN pipelines p
  ON p.workspace_id = u.workspace_id
 AND p.pipeline_id  = u.usage_metadata.dlt_pipeline_id
JOIN system.billing.list_prices lp
  ON lp.sku_name = u.sku_name
 AND lp.cloud    = u.cloud
 AND u.usage_end_time >= lp.price_start_time
 AND (lp.price_end_time IS NULL OR u.usage_end_time < lp.price_end_time)
WHERE u.usage_date >= current_date() - INTERVAL 30 DAYS
  AND p.name LIKE 'fleetpulse%'
GROUP BY ALL
ORDER BY u.usage_date DESC, list_cost DESC;

-- Section 19.6: spend by environment this month
-- FleetPulse spend by environment, this month
SELECT custom_tags['env']   AS env,
       billing_origin_product,
       sum(usage_quantity)  AS dbus
FROM system.billing.usage
WHERE custom_tags['project'] = 'fleetpulse'
  AND usage_date >= date_trunc('MONTH', current_date())
GROUP BY ALL
ORDER BY dbus DESC;
