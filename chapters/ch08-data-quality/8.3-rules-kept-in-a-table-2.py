# Mastering Databricks Lakeflow | Section 8.3 Managing Many Rules | Rules kept in a table
# FRAGMENT: part of a larger file. It does not run on its own.

from utilities.quality import rules_for


@dp.table(name="silver.telematics")
@dp.expect_all_or_drop(rules_for("silver.telematics", "drop"))
@dp.expect_all(rules_for("silver.telematics", "warn"))
def telematics():
    return ...
