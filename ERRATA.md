# Errata and differences from the book

## Corrections to the printed listings

The files in `chapters/` are as printed. The project in `fleetpulse/` includes these corrections.

| Section | Listing | Issue | Correction in `fleetpulse/` |
| --- | --- | --- | --- |
| 2.4 | Production grants | The service principal has no grants on the `ops` schema, which the pipelines write to | Added in `setup/03_production_grants.sql` |
| 2.6 | Sample-data script | The catalog is fixed as `fleetpulse_dev`, so the CI run in section 17.4 would not fill `fleetpulse_test` | Takes a `--catalog` argument. The data is unchanged |
| 14.5 | `reconcile_gold.sql` | Always reads `fleetpulse_prod`, even when the job runs in development or test | The job passes the catalog as a parameter |
| 14.5, 17.1 | `main_job.yml` and `databricks.yml` | `ops_dashboard_id` is used but never declared, so the bundle does not validate | The dashboard task is commented out until you have a dashboard |
| 17.1 | `databricks.yml` | `run_as_sp` has no default, so the development target asks for a service principal it does not use | Empty default added |
| 17.3, 17.4 | Unit tests | `pytest tests/unit` cannot import `utilities` | `pytest.ini` sets the Python path |
| 17.4 | Workflow, `validate` job | The test credentials and two required bundle variables are not available to this job | Test environment and variables added |

## Added to complete the project

The book describes these but does not print them in full:

- `contracts_source` adapters (the answer to exercise 7 in Chapter 6) and `telematics_source` adapters
- Live view for `silver.shipment_status_history` (section 9.5)
- `silver/telematics.py` with its rules in `ops.quality_rules` (section 8.6)
- Pipeline definitions for `fleetpulse_ingest`, `fleetpulse_transform`, `fleetpulse_live` and `fleetpulse_alerts`
- The `write_run_audit` task and the `ops.job_run_audit` table (section 15.3). Failure emails are set on each task, because an audit task that always succeeds can hide an earlier failure
- `load_sample_data` and `check_expected_counts` jobs (section 17.4)

## Not included

- `backfill_job.yml` (section 21.2) and the full month-end job (section 15.6). Their printed listings are in `chapters/ch15-control-flow`
- The fleet roster (section 9.4). It needs roster files that the sample data does not create

## What has been tested

- The sample-data script produces the counts in section 10.6
- The silver and gold queries give those same counts when run as a batch on open-source Apache Spark
- The unit tests pass

The project has **not yet been deployed to a Databricks workspace**. Streaming, AUTO CDC, expectations, the bundle and the live connectors still need that check.
