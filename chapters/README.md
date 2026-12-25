# Listings by chapter

Every code listing in the book, as printed. **Fragment** means the listing shows part of a file and does not run on its own.
For code you can deploy, use the assembled project in [`fleetpulse/`](../fleetpulse).

Chapters 13 and 21 have no separate listings here: Chapter 13 is about AI assistance, and Chapter 21 is the assembled project itself.

## Chapter 2: Setting Up Your Lakeflow Environment

| Section | File | Type |
| --- | --- | --- |
| 2.2 | [`2.2-creating-the-development-objects.sql`](ch02-environment-setup/2.2-creating-the-development-objects.sql) | Complete |
| 2.4 | [`2.4-unity-catalog-grants-for-the-run-as-identity.sql`](ch02-environment-setup/2.4-unity-catalog-grants-for-the-run-as-identity.sql) | Complete |
| 2.5 | [`2.5-declarative-automation-bundles-and-the-cli.sh`](ch02-environment-setup/2.5-declarative-automation-bundles-and-the-cli.sh) | Complete |
| 2.6 | [`2.6-the-script.py`](ch02-environment-setup/2.6-the-script.py) | Complete |
| 2.6 | [`2.6-check-the-result.sql`](ch02-environment-setup/2.6-check-the-result.sql) | Complete |

## Chapter 3: Files and Cloud Storage: Auto Loader and COPY INTO

| Section | File | Type |
| --- | --- | --- |
| 3.2 | [`3.2-write-the-table-in-sql.sql`](ch03-auto-loader-and-copy-into/3.2-write-the-table-in-sql.sql) | Complete |
| 3.2 | [`3.2-or-write-it-in-python.py`](ch03-auto-loader-and-copy-into/3.2-or-write-it-in-python.py) | Complete |
| 3.3 | [`3.3-schema-hints-fixing-what-inference-gets-wrong.sql`](ch03-auto-loader-and-copy-into/3.3-schema-hints-fixing-what-inference-gets-wrong.sql) | Fragment |
| 3.4 | [`3.4-file-notification-with-file-events.sql`](ch03-auto-loader-and-copy-into/3.4-file-notification-with-file-events.sql) | Fragment |
| 3.5 | [`3.5-a-complete-example.sql`](ch03-auto-loader-and-copy-into/3.5-a-complete-example.sql) | Complete |
| 3.6 | [`3.6-one-file-per-table.sql`](ch03-auto-loader-and-copy-into/3.6-one-file-per-table.sql) | Complete |
| 3.6 | [`3.6-run-and-check.sql`](ch03-auto-loader-and-copy-into/3.6-run-and-check.sql) | Complete |

## Chapter 4: Managed Connectors for SaaS and Databases

| Section | File | Type |
| --- | --- | --- |
| 4.2 | [`4.2-move-it-into-a-bundle.yml`](ch04-managed-connectors/4.2-move-it-into-a-bundle.yml) | Complete |
| 4.3 | [`4.3-standard-cdc-as-a-bundle.yml`](ch04-managed-connectors/4.3-standard-cdc-as-a-bundle.yml) | Complete |
| 4.5 | [`4.5-history-tracking-with-scd-type-2.yml`](ch04-managed-connectors/4.5-history-tracking-with-scd-type-2.yml) | Fragment |
| 4.5 | [`4.5-history-tracking-with-scd-type-2.sql`](ch04-managed-connectors/4.5-history-tracking-with-scd-type-2.sql) | Complete |

## Chapter 5: Streaming Sources and Push Ingestion

| Section | File | Type |
| --- | --- | --- |
| 5.2 | [`5.2-in-sql.sql`](ch05-streaming-and-zerobus/5.2-in-sql.sql) | Complete |
| 5.2 | [`5.2-in-python.py`](ch05-streaming-and-zerobus/5.2-in-python.py) | Complete |
| 5.2 | [`5.2-a-first-look-at-the-messages.sql`](ch05-streaming-and-zerobus/5.2-a-first-look-at-the-messages.sql) | Complete |
| 5.3 | [`5.3-amazon-kinesis.sql`](ch05-streaming-and-zerobus/5.3-amazon-kinesis.sql) | Complete |
| 5.3 | [`5.3-azure-event-hubs.sql`](ch05-streaming-and-zerobus/5.3-azure-event-hubs.sql) | Fragment |
| 5.4 | [`5.4-create-the-target-table.sql`](ch05-streaming-and-zerobus/5.4-create-the-target-table.sql) | Complete |
| 5.4 | [`5.4-give-the-gateway-an-identity.sql`](ch05-streaming-and-zerobus/5.4-give-the-gateway-an-identity.sql) | Complete |
| 5.4 | [`5.4-push-records-from-the-gateway.py`](ch05-streaming-and-zerobus/5.4-push-records-from-the-gateway.py) | Complete |

## Chapter 6: Declarative Thinking: Streaming Tables, Materialized Views and Flows

| Section | File | Type |
| --- | --- | --- |
| 6.1 | [`6.1-imperative-versus-declarative.sql`](ch06-declarative-thinking/6.1-imperative-versus-declarative.sql) | Complete |
| 6.3 | [`6.3-when-a-full-refresh-is-dangerous.sql`](ch06-declarative-thinking/6.3-when-a-full-refresh-is-dangerous.sql) | Fragment |
| 6.4 | [`6.4-check-what-actually-happened.sql`](ch06-declarative-thinking/6.4-check-what-actually-happened.sql) | Complete |
| 6.5 | [`6.5-temporary-views.sql`](ch06-declarative-thinking/6.5-temporary-views.sql) | Complete |
| 6.5 | [`6.5-flows.sql`](ch06-declarative-thinking/6.5-flows.sql) | Complete |
| 6.6 | [`6.6-the-adapter-pattern.sql`](ch06-declarative-thinking/6.6-the-adapter-pattern.sql) | Complete |
| 6.6 | [`6.6-the-adapter-pattern-2.sql`](ch06-declarative-thinking/6.6-the-adapter-pattern-2.sql) | Complete |
| 6.6 | [`6.6-the-adapter-pattern.yml`](ch06-declarative-thinking/6.6-the-adapter-pattern.yml) | Complete |
| 6.6 | [`6.6-the-first-silver-tables.sql`](ch06-declarative-thinking/6.6-the-first-silver-tables.sql) | Complete |

## Chapter 7: Building Pipelines in SQL and Python

| Section | File | Type |
| --- | --- | --- |
| 7.2 | [`7.2-the-three-statements.sql`](ch07-pipelines-in-sql-and-python/7.2-the-three-statements.sql) | Fragment |
| 7.2 | [`7.2-declaring-columns-clustering-and-properties.sql`](ch07-pipelines-in-sql-and-python/7.2-declaring-columns-clustering-and-properties.sql) | Fragment |
| 7.3 | [`7.3-a-streaming-table-and-a-materialized-view.py`](ch07-pipelines-in-sql-and-python/7.3-a-streaming-table-and-a-materialized-view.py) | Complete |
| 7.3 | [`7.3-append-flows-in-python.py`](ch07-pipelines-in-sql-and-python/7.3-append-flows-in-python.py) | Fragment |
| 7.3 | [`7.3-where-python-earns-its-place-generating-tables.py`](ch07-pipelines-in-sql-and-python/7.3-where-python-earns-its-place-generating-tables.py) | Fragment |
| 7.5 | [`7.5-reading-a-failure.sql`](ch07-pipelines-in-sql-and-python/7.5-reading-a-failure.sql) | Complete |
| 7.6 | [`7.6-adapters-that-read-as-streams.sql`](ch07-pipelines-in-sql-and-python/7.6-adapters-that-read-as-streams.sql) | Complete |
| 7.6 | [`7.6-three-silver-streaming-tables.sql`](ch07-pipelines-in-sql-and-python/7.6-three-silver-streaming-tables.sql) | Complete |

## Chapter 8: Data Quality with Expectations

| Section | File | Type |
| --- | --- | --- |
| 8.2 | [`8.2-in-sql.sql`](ch08-data-quality/8.2-in-sql.sql) | Fragment |
| 8.2 | [`8.2-in-python.py`](ch08-data-quality/8.2-in-python.py) | Fragment |
| 8.3 | [`8.3-grouped-expectations-in-python.py`](ch08-data-quality/8.3-grouped-expectations-in-python.py) | Fragment |
| 8.3 | [`8.3-rules-kept-in-a-table.sql`](ch08-data-quality/8.3-rules-kept-in-a-table.sql) | Complete |
| 8.3 | [`8.3-rules-kept-in-a-table.py`](ch08-data-quality/8.3-rules-kept-in-a-table.py) | Complete |
| 8.3 | [`8.3-rules-kept-in-a-table-2.py`](ch08-data-quality/8.3-rules-kept-in-a-table-2.py) | Fragment |
| 8.4 | [`8.4-fleetpulse-fuel-quarantine.sql`](ch08-data-quality/8.4-fleetpulse-fuel-quarantine.sql) | Complete |
| 8.5 | [`8.5-in-the-event-log.sql`](ch08-data-quality/8.5-in-the-event-log.sql) | Complete |
| 8.6 | [`8.6-fuel-routed-through-the-quarantine-view.sql`](ch08-data-quality/8.6-fuel-routed-through-the-quarantine-view.sql) | Complete |
| 8.6 | [`8.6-scans-drop-what-cannot-be-used.sql`](ch08-data-quality/8.6-scans-drop-what-cannot-be-used.sql) | Fragment |

## Chapter 9: CDC and Slowly Changing Dimensions

| Section | File | Type |
| --- | --- | --- |
| 9.2 | [`9.2-in-sql.sql`](ch09-cdc-and-scd/9.2-in-sql.sql) | Complete |
| 9.2 | [`9.2-in-python.py`](ch09-cdc-and-scd/9.2-in-python.py) | Complete |
| 9.3 | [`9.3-fleetpulse-a-shipment-status-timeline.sql`](ch09-cdc-and-scd/9.3-fleetpulse-a-shipment-status-timeline.sql) | Complete |
| 9.3 | [`9.3-three-questions-scd-type-2-answers.sql`](ch09-cdc-and-scd/9.3-three-questions-scd-type-2-answers.sql) | Complete |
| 9.3 | [`9.3-track-history-only-where-it-matters.sql`](ch09-cdc-and-scd/9.3-track-history-only-where-it-matters.sql) | Fragment |
| 9.4 | [`9.4-fleetpulse-the-fleet-roster.py`](ch09-cdc-and-scd/9.4-fleetpulse-the-fleet-roster.py) | Complete |
| 9.4 | [`9.4-things-to-know.sql`](ch09-cdc-and-scd/9.4-things-to-know.sql) | Complete |
| 9.5 | [`9.5-development-auto-cdc-over-the-change-files.sql`](ch09-cdc-and-scd/9.5-development-auto-cdc-over-the-change-files.sql) | Complete |
| 9.5 | [`9.5-test-and-production-read-the-connector-s-result.sql`](ch09-cdc-and-scd/9.5-test-and-production-read-the-connector-s-result.sql) | Complete |
| 9.5 | [`9.5-check-the-result-in-development.sql`](ch09-cdc-and-scd/9.5-check-the-result-in-development.sql) | Complete |
| 9.6 | [`9.6-read-it-in-batch-from-a-materialized-view.sql`](ch09-cdc-and-scd/9.6-read-it-in-batch-from-a-materialized-view.sql) | Complete |
| 9.6 | [`9.6-stream-its-change-data-feed.py`](ch09-cdc-and-scd/9.6-stream-its-change-data-feed.py) | Fragment |

## Chapter 10: The Medallion Architecture with Pipelines

| Section | File | Type |
| --- | --- | --- |
| 10.2 | [`10.2-fleetpulse-fuel-de-duplicating-a-stream.py`](ch10-medallion/10.2-fleetpulse-fuel-de-duplicating-a-stream.py) | Complete |
| 10.2 | [`10.2-batch-de-duplication-in-a-materialized-view.sql`](ch10-medallion/10.2-batch-de-duplication-in-a-materialized-view.sql) | Complete |
| 10.3 | [`10.3-stream-static-joins-enrich-as-you-go.sql`](ch10-medallion/10.3-stream-static-joins-enrich-as-you-go.sql) | Complete |
| 10.3 | [`10.3-stream-stream-joins-pair-events-in-time.py`](ch10-medallion/10.3-stream-stream-joins-pair-events-in-time.py) | Fragment |
| 10.4 | [`10.4-a-silver-helper-distance-per-truck-per-day.sql`](ch10-medallion/10.4-a-silver-helper-distance-per-truck-per-day.sql) | Complete |
| 10.4 | [`10.4-fuel-cost-per-kilometre.sql`](ch10-medallion/10.4-fuel-cost-per-kilometre.sql) | Complete |
| 10.4 | [`10.4-failed-deliveries-by-customer.sql`](ch10-medallion/10.4-failed-deliveries-by-customer.sql) | Complete |
| 10.4 | [`10.4-guard-the-gold-numbers.sql`](ch10-medallion/10.4-guard-the-gold-numbers.sql) | Fragment |
| 10.5 | [`10.5-describe-the-table-and-every-column.sql`](ch10-medallion/10.5-describe-the-table-and-every-column.sql) | Fragment |

## Chapter 11: Real-Time Mode and Sinks

| Section | File | Type |
| --- | --- | --- |
| 11.3 | [`11.3-the-positions-topic.json`](ch11-real-time-and-sinks/11.3-the-positions-topic.json) | Fragment |
| 11.3 | [`11.3-the-at-risk-lookup.sql`](ch11-real-time-and-sinks/11.3-the-at-risk-lookup.sql) | Complete |
| 11.3 | [`11.3-the-dashboard-continuous-not-real-time.sql`](ch11-real-time-and-sinks/11.3-the-dashboard-continuous-not-real-time.sql) | Complete |
| 11.4 | [`11.4-one-real-time-flow.py`](ch11-real-time-and-sinks/11.4-one-real-time-flow.py) | Complete |
| 11.5 | [`11.5-creating-sinks.py`](ch11-real-time-and-sinks/11.5-creating-sinks.py) | Fragment |
| 11.5 | [`11.5-writing-to-a-sink.py`](ch11-real-time-and-sinks/11.5-writing-to-a-sink.py) | Fragment |

## Chapter 12: Visual Pipelines with Lakeflow Designer

| Section | File | Type |
| --- | --- | --- |
| 12.3 | [`12.3-building-it-step-by-step.sql`](ch12-lakeflow-designer/12.3-building-it-step-by-step.sql) | Fragment |
| 12.4 | [`12.4-deploy-it-with-a-bundle.yml`](ch12-lakeflow-designer/12.4-deploy-it-with-a-bundle.yml) | Complete |

## Chapter 14: Jobs, Tasks and Triggers

| Section | File | Type |
| --- | --- | --- |
| 14.3 | [`14.3-data-readiness-conditions.sql`](ch14-jobs-and-triggers/14.3-data-readiness-conditions.sql) | Fragment |
| 14.5 | [`14.5-the-reconciliation-check.sql`](ch14-jobs-and-triggers/14.5-the-reconciliation-check.sql) | Complete |
| 14.5 | [`14.5-as-a-bundle.yml`](ch14-jobs-and-triggers/14.5-as-a-bundle.yml) | Complete |

## Chapter 15: Control Flow and Advanced Patterns

| Section | File | Type |
| --- | --- | --- |
| 15.2 | [`15.2-setting-a-value.py`](ch15-control-flow/15.2-setting-a-value.py) | Complete |
| 15.4 | [`15.4-fleetpulse-one-report-per-region.yml`](ch15-control-flow/15.4-fleetpulse-one-report-per-region.yml) | Fragment |
| 15.6 | [`15.6-the-snapshot-task.sql`](ch15-control-flow/15.6-the-snapshot-task.sql) | Complete |

## Chapter 16: Replacing Airflow and Legacy Orchestrators

| Section | File | Type |
| --- | --- | --- |
| 16.3 | [`16.3-before-airflow.py`](ch16-replacing-airflow/16.3-before-airflow.py) | Complete |
| 16.4 | [`16.4-airflow-triggers-lakeflow.py`](ch16-replacing-airflow/16.4-airflow-triggers-lakeflow.py) | Complete |

## Chapter 17: CI/CD with Declarative Automation Bundles and Git

| Section | File | Type |
| --- | --- | --- |
| 17.1 | [`17.1-the-fleetpulse-bundle.yml`](ch17-cicd-with-bundles/17.1-the-fleetpulse-bundle.yml) | Complete |
| 17.3 | [`17.3-unit-tests-keep-logic-testable.py`](ch17-cicd-with-bundles/17.3-unit-tests-keep-logic-testable.py) | Complete |
| 17.3 | [`17.3-pytest.ini`](ch17-cicd-with-bundles/17.3-pytest.ini) | Complete |
| 17.3 | [`17.3-pipeline-tests-sample-data-plus-expected-numbers.sql`](ch17-cicd-with-bundles/17.3-pipeline-tests-sample-data-plus-expected-numbers.sql) | Complete |
| 17.4 | [`17.4-the-workflow-file.yml`](ch17-cicd-with-bundles/17.4-the-workflow-file.yml) | Complete |

## Chapter 18: Observability: Event Logs, System Tables and Alerts

| Section | File | Type |
| --- | --- | --- |
| 18.2 | [`18.2-the-pipeline-event-log.sql`](ch18-observability/18.2-the-pipeline-event-log.sql) | Fragment |
| 18.2 | [`18.2-publish-the-log-where-you-can-use-it.yml`](ch18-observability/18.2-publish-the-log-where-you-can-use-it.yml) | Fragment |
| 18.2 | [`18.2-publish-the-log-where-you-can-use-it.sql`](ch18-observability/18.2-publish-the-log-where-you-can-use-it.sql) | Complete |
| 18.2 | [`18.2-three-queries-fleetpulse-runs-every-day.sql`](ch18-observability/18.2-three-queries-fleetpulse-runs-every-day.sql) | Complete |
| 18.2 | [`18.2-three-queries-fleetpulse-runs-every-day-2.sql`](ch18-observability/18.2-three-queries-fleetpulse-runs-every-day-2.sql) | Complete |
| 18.2 | [`18.2-three-queries-fleetpulse-runs-every-day-3.sql`](ch18-observability/18.2-three-queries-fleetpulse-runs-every-day-3.sql) | Complete |
| 18.3 | [`18.3-failed-fleetpulse-runs-in-the-last-seven-days.sql`](ch18-observability/18.3-failed-fleetpulse-runs-in-the-last-seven-days.sql) | Complete |
| 18.3 | [`18.3-are-runs-getting-slower.sql`](ch18-observability/18.3-are-runs-getting-slower.sql) | Complete |
| 18.3 | [`18.3-pipeline-updates-including-full-refreshes.sql`](ch18-observability/18.3-pipeline-updates-including-full-refreshes.sql) | Complete |
| 18.4 | [`18.4-the-job-and-the-pipeline-fail-loudly.yml`](ch18-observability/18.4-the-job-and-the-pipeline-fail-loudly.yml) | Fragment |
| 18.4 | [`18.4-sql-alerts-on-the-data.sql`](ch18-observability/18.4-sql-alerts-on-the-data.sql) | Complete |

## Chapter 19: Performance and Cost

| Section | File | Type |
| --- | --- | --- |
| 19.1 | [`19.1-daily-cost-per-fleetpulse-pipeline.sql`](ch19-performance-and-cost/19.1-daily-cost-per-fleetpulse-pipeline.sql) | Complete |
| 19.2 | [`19.2-choose-a-performance-mode.yml`](ch19-performance-and-cost/19.2-choose-a-performance-mode.yml) | Fragment |
| 19.3 | [`19.3-conditions-for-incremental-refresh.sql`](ch19-performance-and-cost/19.3-conditions-for-incremental-refresh.sql) | Fragment |
| 19.3 | [`19.3-find-out-what-actually-happened.sql`](ch19-performance-and-cost/19.3-find-out-what-actually-happened.sql) | Complete |
| 19.6 | [`19.6-tag-serverless-usage.sql`](ch19-performance-and-cost/19.6-tag-serverless-usage.sql) | Complete |

## Chapter 20: Security and Governance

| Section | File | Type |
| --- | --- | --- |
| 20.1 | [`20.1-permissions-on-pipelines-and-jobs.yml`](ch20-security-and-governance/20.1-permissions-on-pipelines-and-jobs.yml) | Fragment |
| 20.3 | [`20.3-on-the-table-in-the-pipeline.sql`](ch20-security-and-governance/20.3-on-the-table-in-the-pipeline.sql) | Complete |
| 20.3 | [`20.3-on-the-table-in-the-pipeline-2.sql`](ch20-security-and-governance/20.3-on-the-table-in-the-pipeline-2.sql) | Fragment |
| 20.3 | [`20.3-by-policy-with-governed-tags.sql`](ch20-security-and-governance/20.3-by-policy-with-governed-tags.sql) | Complete |
| 20.5 | [`20.5-lineage-what-depends-on-what.sql`](ch20-security-and-governance/20.5-lineage-what-depends-on-what.sql) | Complete |
| 20.5 | [`20.5-audit-who-did-what.sql`](ch20-security-and-governance/20.5-audit-who-did-what.sql) | Complete |

## Appendix B: Pipeline Syntax Cheat Sheet

| Section | File | Type |
| --- | --- | --- |
| B | [`B-ingestion.sql`](appendix-b-cheat-sheet/B-ingestion.sql) | Complete |
| B | [`B-ingestion.py`](appendix-b-cheat-sheet/B-ingestion.py) | Fragment |
| B | [`B-change-data-capture.sql`](appendix-b-cheat-sheet/B-change-data-capture.sql) | Complete |
| B | [`B-change-data-capture.py`](appendix-b-cheat-sheet/B-change-data-capture.py) | Fragment |
