# Mastering Databricks Lakeflow | Section 9.2 AUTO CDC: Keys, Sequencing, Deletes and Columns | In Python

from pyspark import pipelines as dp
from pyspark.sql.functions import col, expr

dp.create_streaming_table("silver.shipments")

dp.create_auto_cdc_flow(
    target="silver.shipments",
    source="shipment_changes_source",
    keys=["shipment_id"],
    sequence_by=col("change_ts"),
    apply_as_deletes=expr("op = 'DELETE'"),
    except_column_list=["op", "source_file", "ingested_at", "_rescued_data"],
    stored_as_scd_type=1,
)
