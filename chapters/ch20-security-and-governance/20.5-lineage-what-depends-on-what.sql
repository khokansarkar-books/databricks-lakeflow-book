-- Mastering Databricks Lakeflow | Section 20.5 Lineage, Audit and Deletion Requests | Lineage: what depends on what

SELECT DISTINCT target_table_full_name, entity_type, entity_id
FROM system.access.table_lineage
WHERE source_table_full_name = 'fleetpulse_prod.silver.customers'
  AND event_date >= current_date() - INTERVAL 30 DAYS;
