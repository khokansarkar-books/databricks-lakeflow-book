-- Mastering Databricks Lakeflow | Section 9.3 SCD Type 2: Keeping History | Track history only where it matters
-- FRAGMENT: part of a larger file. It does not run on its own.

STORED AS SCD TYPE 2
TRACK HISTORY ON * EXCEPT (phone, email)
