# Mastering Databricks Lakeflow | Appendix B: Pipeline Syntax Cheat Sheet | Change data capture
# FRAGMENT: part of a larger file. It does not run on its own.

dp.create_streaming_table("customers_history")
dp.create_auto_cdc_flow(
    target="customers_history",
    source="customer_changes",
    keys=["customer_id"],
    sequence_by="change_ts",
    apply_as_deletes="op = 'DELETE'",
    except_column_list=["op"],
    stored_as_scd_type=2,
)
