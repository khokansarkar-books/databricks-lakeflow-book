CREATE TEMPORARY VIEW scans_source AS
SELECT scan_id, shipment_id, scan_type, depot_id, scan_ts
FROM STREAM bronze.depot_scans_raw;
