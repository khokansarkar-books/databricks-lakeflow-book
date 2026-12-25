-- Mastering Databricks Lakeflow | Appendix B: Pipeline Syntax Cheat Sheet | Change data capture

CREATE OR REFRESH STREAMING TABLE silver.customers_history;

CREATE FLOW customers_cdc AS AUTO CDC INTO silver.customers_history
FROM STREAM bronze.customer_changes
KEYS (customer_id)
APPLY AS DELETE WHEN op = 'DELETE'
SEQUENCE BY change_ts
COLUMNS * EXCEPT (op)
STORED AS SCD TYPE 2
TRACK HISTORY ON * EXCEPT (phone);
