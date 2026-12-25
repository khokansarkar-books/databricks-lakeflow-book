-- Mastering Databricks Lakeflow | Section 20.3 Protecting Rows and Columns | Option 2: by policy, with governed tags

CREATE POLICY mask_contact_details
ON SCHEMA fleetpulse_prod.gold
COMMENT 'Mask customer contact details for everyone but customer service'
COLUMN MASK fleetpulse_prod.governance.mask_contact
TO `account users`
EXCEPT `sp-fleetpulse-prod`
FOR TABLES
MATCH COLUMNS has_tag_value('pii', 'contact') AS c
ON COLUMN c;
