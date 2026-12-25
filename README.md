# Mastering Databricks Lakeflow: companion code

Code for **Mastering Databricks Lakeflow** by **Khokan Sarkar**, January 2027 edition.
Part of *The Databricks Data and AI Engineering Series*.

The book builds one data platform for FleetPulse, a fictional logistics company. This repository holds that platform as a project you can deploy, plus every code listing from the book.

## What is here

| Folder | Use it when you want to |
| --- | --- |
| [`fleetpulse/`](fleetpulse) | Run the finished project: sample data, pipelines, a job, tests and monitoring queries |
| [`chapters/`](chapters) | Copy a listing while you read. Files are named by book section |
| [`ERRATA.md`](ERRATA.md) | See corrections, and where the project differs from the printed code |

## Before you start

- A Databricks workspace with Unity Catalog and serverless compute
- Permission to create a catalog, or an existing catalog you can use
- A SQL warehouse, for the check queries and the main job
- The [Databricks CLI](https://docs.databricks.com/dev-tools/cli/), signed in to your workspace

You do not need Salesforce, SQL Server or Kafka. The development target uses generated sample files.

> Running this project uses billable compute. Pipelines and jobs in the development target run only when you start them.

## Run it

1. **Create the objects.** In a SQL editor, run [`setup/01_create_objects.sql`](fleetpulse/setup/01_create_objects.sql), then [`setup/02_ops_tables.sql`](fleetpulse/setup/02_ops_tables.sql).

2. **Set your workspace.** In [`fleetpulse/databricks.yml`](fleetpulse/databricks.yml), replace the `host` values with your own workspace address.

3. **Deploy.**

   ```bash
   cd fleetpulse
   export BUNDLE_VAR_warehouse_id=<your-sql-warehouse-id>
   databricks bundle validate -t dev
   databricks bundle deploy -t dev
   ```

4. **Load the data and run the pipelines.**

   ```bash
   databricks bundle run -t dev load_sample_data
   databricks bundle run -t dev fleetpulse_ingest
   databricks bundle run -t dev fleetpulse_transform
   ```

5. **Check the result.** This job fails if a count is wrong.

   ```bash
   databricks bundle run -t dev check_expected_counts
   ```

| Table | Expected rows |
| --- | --- |
| `silver.fuel_transactions` | 416 |
| `ops.fuel_transactions_quarantine` | 3 |
| `silver.shipments` | 2,100 |
| `gold.failed_deliveries_monthly` | 200 |

The full list is in section 10.6 of the book.

## Go further

- **Whole job:** `databricks bundle run -t dev fleetpulse_main` runs ingest, transform, reconciliation and the audit step (Chapters 14 and 15).
- **Monitoring:** after both pipelines have run, run [`monitoring/ops_views.sql`](fleetpulse/monitoring/ops_views.sql) (Chapters 8, 18 and 19).
- **Real sources:** the Salesforce, SQL Server and Kafka resources are in [`resources/live/`](fleetpulse/resources/live). They are switched off until you create the connections and uncomment them in `databricks.yml` (Chapters 4, 5 and 11).
- **CI/CD:** the GitHub Actions workflow is in [`fleetpulse/.github/workflows/`](fleetpulse/.github/workflows/fleetpulse.yml). It runs only when `fleetpulse/` is the root of its own repository (Chapter 17).
- **Unit tests:** `cd fleetpulse && pip install pytest && pytest`. No Databricks connection is needed.

## Clean up

```bash
databricks bundle destroy -t dev
```

Then, if you created the catalog only for this book, run `DROP CATALOG fleetpulse_dev CASCADE`. This permanently deletes everything in it.

## Questions and corrections

Lakeflow changes quickly. If something does not work, open an issue with the section number, the error message and your cloud (AWS, Azure or Google Cloud).

## Licence

The code is under the [MIT Licence](LICENSE). The licence covers the code only: the text, diagrams and cover of the book are © Khokan Sarkar, all rights reserved.

Databricks and Lakeflow are trademarks of Databricks, Inc. This is an independent project, not affiliated with or endorsed by Databricks.
