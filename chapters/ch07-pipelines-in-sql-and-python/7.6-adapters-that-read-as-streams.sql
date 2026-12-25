-- Mastering Databricks Lakeflow | Section 7.6 FleetPulse: The Silver Layer for Fuel, Scans and Telematics | Adapters that read as streams

-- adapters/sim/scans_source.sql
CREATE TEMPORARY VIEW scans_source AS
SELECT scan_id, shipment_id, scan_type, depot_id, scan_ts
FROM STREAM bronze.depot_scans_raw;

-- adapters/live/scans_source.sql
CREATE TEMPORARY VIEW scans_source AS
SELECT message_value:scan_id::string     AS scan_id,
       message_value:shipment_id::string AS shipment_id,
       message_value:scan_type::string   AS scan_type,
       message_value:depot_id::string    AS depot_id,
       message_value:scan_ts::string     AS scan_ts
FROM STREAM bronze.depot_scans_raw;
