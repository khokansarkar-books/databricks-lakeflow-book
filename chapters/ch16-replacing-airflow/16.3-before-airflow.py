# Mastering Databricks Lakeflow | Section 16.3 Translating a Real DAG | Before: Airflow

# dags/fleetpulse_nightly.py  (the old way)
from airflow import DAG
from airflow.operators.python import BranchPythonOperator
from airflow.operators.empty import EmptyOperator
from airflow.operators.email import EmailOperator
from airflow.providers.amazon.aws.sensors.s3 import S3KeySensor
from airflow.providers.databricks.operators.databricks import DatabricksSubmitRunOperator
import pendulum


def choose_branch(ds, **_):
    d = pendulum.parse(ds)
    return "month_end_report" if d.add(days=1).day == 1 else "skip"


with DAG("fleetpulse_nightly", schedule="0 1 * * *",
         start_date=pendulum.datetime(2025, 1, 1), catchup=False) as dag:
    wait_for_fuel = S3KeySensor(task_id="wait_for_fuel",
                                bucket_key="s3://fleetpulse-landing/fuel/fuel_{{ ds_nodash }}.csv",
                                poke_interval=300, timeout=6 * 3600)
    ingest = DatabricksSubmitRunOperator(task_id="ingest", json={...})
    transform = DatabricksSubmitRunOperator(task_id="transform", json={...})
    branch = BranchPythonOperator(task_id="branch", python_callable=choose_branch)
    report = DatabricksSubmitRunOperator(task_id="month_end_report", json={...})
    skip = EmptyOperator(task_id="skip")
    email = EmailOperator(task_id="email_finance", to="finance@example.com",
                          subject="Fuel data ready {{ ds }}", html_content="...",
                          trigger_rule="none_failed_min_one_success")

    wait_for_fuel >> ingest >> transform >> branch >> [report, skip] >> email
