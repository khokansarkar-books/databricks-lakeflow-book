-- Mastering Databricks Lakeflow | Section 3.4 How Auto Loader Finds New Files | File notification with file events
-- FRAGMENT: part of a larger file. It does not run on its own.

FROM STREAM read_files(
  '/Volumes/${catalog}/landing/fuel_cards/',
  format               => 'csv',
  header               => true,
  useManagedFileEvents => true
)
