# Mastering Databricks Lakeflow | Section 2.5 Your Development Tools | Declarative Automation Bundles and the CLI

# Authenticate once per workspace
databricks auth login --host https://<your-workspace-url>

# Create a new bundle project from a template
databricks bundle init

# Check the configuration, deploy to dev, and run a pipeline
databricks bundle validate
databricks bundle deploy -t dev
databricks bundle run -t dev fleetpulse_ingest
