# Mastering Databricks Lakeflow | Section 8.2 Expectations and Their Three Actions | In Python
# FRAGMENT: part of a larger file. It does not run on its own.

@dp.table(name="silver.fuel_transactions")
@dp.expect_or_drop("has_transaction_id", "transaction_id IS NOT NULL")
@dp.expect_or_drop("positive_litres", "litres > 0")
@dp.expect("plausible_price", "price_per_litre BETWEEN 0.5 AND 5.0")
def fuel_transactions():
    return ...
