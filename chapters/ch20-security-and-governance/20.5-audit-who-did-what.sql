-- Mastering Databricks Lakeflow | Section 20.5 Lineage, Audit and Deletion Requests | Audit: who did what

SELECT event_time, user_identity.email AS who, service_name, action_name, request_params
FROM system.access.audit
WHERE service_name IN ('deltaPipelines', 'jobs', 'unityCatalog')
  AND event_date >= current_date() - INTERVAL 7 DAYS
  AND user_identity.email NOT LIKE '%sp-fleetpulse%'      -- adjust to how your principals appear
ORDER BY event_time DESC;
