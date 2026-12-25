-- Mastering Databricks Lakeflow | Section 8.3 Managing Many Rules | Rules kept in a table

CREATE TABLE IF NOT EXISTS fleetpulse_dev.ops.quality_rules (
  dataset    STRING,   -- e.g. 'silver.telematics'
  rule_name  STRING,
  condition  STRING,   -- a SQL condition that is true for good rows
  action     STRING    -- 'warn' or 'drop'
);
