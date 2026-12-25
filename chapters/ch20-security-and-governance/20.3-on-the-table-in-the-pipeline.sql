-- Mastering Databricks Lakeflow | Section 20.3 Protecting Rows and Columns | Option 1: on the table, in the pipeline

CREATE FUNCTION fleetpulse_prod.governance.region_filter(region STRING)
RETURNS BOOLEAN
RETURN is_account_group_member('fleetpulse-hq')
    OR is_account_group_member(concat('fleetpulse-region-', lower(region)));

CREATE FUNCTION fleetpulse_prod.governance.mask_contact(value STRING)
RETURNS STRING
RETURN CASE WHEN is_account_group_member('fleetpulse-customer-service') THEN value
            ELSE '***' END;
