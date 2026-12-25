-- Mastering Databricks Lakeflow | Section 2.4 Identities and Permissions | Unity Catalog grants for the run-as identity

-- Let the production service principal build every layer
GRANT USE CATALOG ON CATALOG fleetpulse_prod TO `sp-fleetpulse-prod`;

GRANT USE SCHEMA, CREATE TABLE, CREATE MATERIALIZED VIEW
  ON SCHEMA fleetpulse_prod.bronze TO `sp-fleetpulse-prod`;
GRANT USE SCHEMA, CREATE TABLE, CREATE MATERIALIZED VIEW
  ON SCHEMA fleetpulse_prod.silver TO `sp-fleetpulse-prod`;
GRANT USE SCHEMA, CREATE TABLE, CREATE MATERIALIZED VIEW
  ON SCHEMA fleetpulse_prod.gold   TO `sp-fleetpulse-prod`;

-- Let it read and write the incoming files
GRANT USE SCHEMA ON SCHEMA fleetpulse_prod.landing TO `sp-fleetpulse-prod`;
GRANT READ VOLUME, WRITE VOLUME
  ON VOLUME fleetpulse_prod.landing.fuel_cards TO `sp-fleetpulse-prod`;

-- Let it write the operations tables (quarantine, quality, audit)
GRANT USE SCHEMA, CREATE TABLE, CREATE MATERIALIZED VIEW, SELECT, MODIFY
  ON SCHEMA fleetpulse_prod.ops TO `sp-fleetpulse-prod`;

-- Analysts read gold only
GRANT USE CATALOG ON CATALOG fleetpulse_prod TO `fleetpulse-analysts`;
GRANT USE SCHEMA, SELECT ON SCHEMA fleetpulse_prod.gold TO `fleetpulse-analysts`;
