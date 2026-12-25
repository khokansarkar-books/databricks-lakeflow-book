-- Section 2.2. Run once per environment.
-- For test and production, replace fleetpulse_dev with fleetpulse_test or fleetpulse_prod.

-- 1. Catalog for the development environment
CREATE CATALOG IF NOT EXISTS fleetpulse_dev
  COMMENT 'FleetPulse development environment';

USE CATALOG fleetpulse_dev;

-- 2. One schema per layer
CREATE SCHEMA IF NOT EXISTS landing COMMENT 'Raw files before ingestion';
CREATE SCHEMA IF NOT EXISTS bronze  COMMENT 'Source data as it arrived';
CREATE SCHEMA IF NOT EXISTS silver  COMMENT 'Cleaned and validated data';
CREATE SCHEMA IF NOT EXISTS gold    COMMENT 'Business-ready tables';
CREATE SCHEMA IF NOT EXISTS ops     COMMENT 'Pipeline monitoring and audit';

-- 3. Managed volumes for incoming files
CREATE VOLUME IF NOT EXISTS landing.fuel_cards
  COMMENT 'Daily CSV files from the fuel-card provider';
CREATE VOLUME IF NOT EXISTS landing.checkpoints
  COMMENT 'Working storage for schema tracking and checkpoints';
