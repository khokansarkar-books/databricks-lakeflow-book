CREATE TEMPORARY VIEW scans_source AS
SELECT message_value:scan_id::string     AS scan_id,
       message_value:shipment_id::string AS shipment_id,
       message_value:scan_type::string   AS scan_type,
       message_value:depot_id::string    AS depot_id,
       message_value:scan_ts::string     AS scan_ts
FROM STREAM bronze.depot_scans_raw;
