-- Mastering Databricks Lakeflow | Section 19.6 Attribute and Review Costs | Tag serverless usage

-- FleetPulse spend by environment, this month
SELECT custom_tags['env']   AS env,
       billing_origin_product,
       sum(usage_quantity)  AS dbus
FROM system.billing.usage
WHERE custom_tags['project'] = 'fleetpulse'
  AND usage_date >= date_trunc('MONTH', current_date())
GROUP BY ALL
ORDER BY dbus DESC;
