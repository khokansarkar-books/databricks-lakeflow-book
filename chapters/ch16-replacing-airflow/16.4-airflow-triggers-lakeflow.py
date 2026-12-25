# Mastering Databricks Lakeflow | Section 16.4 Coexistence: Running Both During the Move | Airflow triggers Lakeflow

from airflow.providers.databricks.operators.databricks import DatabricksRunNowOperator

run_main = DatabricksRunNowOperator(
    task_id="run_fleetpulse_main",
    databricks_conn_id="databricks_prod",
    job_id=123456789,          # fleetpulse_main; it is incremental, so no date is passed
)
