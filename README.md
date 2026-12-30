<p align="center">
  <a href="https://www.amazon.com/dp/B0GZ46MK6C"><img src="docs/images/cover.jpg" alt="Mastering Databricks Lakeflow, January 2027 edition, by Khokan Sarkar" width="260"></a>
</p>

<h1 align="center">Mastering Databricks Lakeflow</h1>

<p align="center"><b>Ingestion, Declarative Pipelines and Orchestration on the Lakehouse</b><br>
Companion code for the book by <b>Khokan Sarkar</b> · January 2027 edition<br>
<i>The Databricks Data and AI Engineering Series</i></p>

<p align="center">
  <a href="https://www.amazon.com/dp/B0GZ46MK6C"><b>Kindle edition on Amazon</b></a> &nbsp;·&nbsp;
  <a href="https://www.amazon.com/dp/B0HWYX5DNN"><b>Paperback on Amazon</b></a>
</p>

---

## About the book

*Mastering Databricks Lakeflow* teaches Databricks Lakeflow by building one complete data platform for FleetPulse, a fictional logistics company with five data sources. Chapter by chapter you ingest its data with **Lakeflow Connect** and **Auto Loader**, shape it with **Lakeflow Spark Declarative Pipelines** (formerly Delta Live Tables), orchestrate it with **Lakeflow Jobs**, and deploy, monitor, tune and secure it with **Declarative Automation Bundles**, system tables and Unity Catalog.

This repository holds that platform as a project you can deploy, plus every code listing from the book, named by section.

<p align="center">
  <img src="docs/images/fleetpulse-reference-architecture.png" alt="FleetPulse reference architecture: five sources flow through bronze, silver and gold, run by Lakeflow Jobs under Unity Catalog" width="820">
  <br><sub>Figure 1.4 from the book: the FleetPulse reference architecture</sub>
</p>

### What you will build

- Ingestion of files, SaaS apps, databases and streams with Auto Loader, managed connectors, Kafka and Zerobus
- Streaming tables and materialized views in SQL and Python, with expectations and a quarantine pattern
- Change data capture and SCD Type 1 and Type 2 with AUTO CDC
- A bronze, silver and gold medallion, plus a real-time path for operational alerts
- A main job with triggers, retries, a reconciliation check and an audit step
- CI/CD with bundles and GitHub Actions, unit tests and pipeline tests with known row counts
- Monitoring and cost queries on event logs and system tables

<p align="center">
  <img src="docs/images/fleetpulse-medallion.png" alt="FleetPulse medallion: bronze, silver and gold tables" width="820">
  <br><sub>Figure 10.1: the FleetPulse medallion after Chapter 10</sub>
</p>

<p align="center">
  <img src="docs/images/fleetpulse-end-to-end.png" alt="FleetPulse end to end: five sources, one lakehouse, four ways to use it" width="820">
  <br><sub>Figure 21.1: the finished FleetPulse platform</sub>
</p>

The book explains every step, the design choices behind it and the trade-offs, with 26 diagrams, review questions in every chapter and a map to the Databricks Data Engineer Associate and Professional exams. **[Get the Kindle edition](https://www.amazon.com/dp/B0GZ46MK6C)** or **[the paperback](https://www.amazon.com/dp/B0HWYX5DNN)**.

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

## Enjoying the book?

If this book or its code helped you, please consider leaving a short, honest review on Amazon. Reviews help other engineers find the book and help keep the series up to date.

**[Write a review on Amazon](https://www.amazon.com/review/create-review?asin=B0GZ46MK6C)** · ⭐ Star this repository on GitHub

## On the website

- [Posts from this book](https://khokansarkar-books.github.io/books/databricks-lakeflow/#posts): short, practical fixes for real problems

## Also in The Databricks Data and AI Engineering Series

- *Databricks for Data Engineers*
- *Mastering Databricks Unity Catalog*
- *Mastering Databricks Lakebase*
- *Building AI Agents on Databricks*
- *Building Production Agentic Solutions on Databricks*
- *The Data Architect's Guide to Databricks*
- *Databricks AI/BI and Advanced Analytics*
- *Databricks Genie & Ontology*

[See all books by Khokan Sarkar on Amazon](https://www.amazon.com/s?k=Khokan+Sarkar+Databricks)

## Licence

The code is under the [MIT Licence](LICENSE). The licence covers the code only: the text, diagrams and cover of the book, including the images in [`docs/images`](docs/images), are © Khokan Sarkar, all rights reserved.

Databricks and Lakeflow are trademarks of Databricks, Inc. This is an independent project, not affiliated with or endorsed by Databricks.
