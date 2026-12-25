-- Mastering Databricks Lakeflow | Section 2.6 Generating FleetPulse Sample Data | Check the result

LIST '/Volumes/fleetpulse_dev/landing/fuel_cards/';

SELECT *
FROM read_files('/Volumes/fleetpulse_dev/landing/fuel_cards/', format => 'csv')
LIMIT 10;
