# Mastering Databricks Lakeflow | Appendix B: Pipeline Syntax Cheat Sheet | Ingestion
# FRAGMENT: part of a larger file. It does not run on its own.

@dp.table
def files_raw():
    return (spark.readStream.format("cloudFiles")
            .option("cloudFiles.format", "csv")
            .load("/Volumes/cat/landing/files/"))
