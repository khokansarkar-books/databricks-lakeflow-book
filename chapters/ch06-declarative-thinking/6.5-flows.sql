-- Mastering Databricks Lakeflow | Section 6.5 Views, Flows and Sinks | Flows

CREATE OR REFRESH STREAMING TABLE depot_scans_all;

CREATE FLOW scans_north AS INSERT INTO depot_scans_all BY NAME
SELECT * FROM STREAM bronze.depot_scans_north_raw;

CREATE FLOW scans_south AS INSERT INTO depot_scans_all BY NAME
SELECT * FROM STREAM bronze.depot_scans_south_raw;
