-- Mastering Databricks Lakeflow | Section 5.4 Zerobus Ingest: Pushing Telematics into Delta | Step 2: Give the gateway an identity

GRANT USE CATALOG ON CATALOG fleetpulse_prod TO `sp-fleet-gateway`;
GRANT USE SCHEMA  ON SCHEMA  fleetpulse_prod.bronze TO `sp-fleet-gateway`;
GRANT MODIFY, SELECT ON TABLE fleetpulse_prod.bronze.telematics_raw TO `sp-fleet-gateway`;
