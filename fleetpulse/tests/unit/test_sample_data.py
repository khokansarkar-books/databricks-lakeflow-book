"""Checks that the generator still produces the counts printed in section 10.6."""
import csv
import json
import runpy
import sys
import types
from pathlib import Path

import pytest

SCRIPT = Path(__file__).parents[2] / "scripts" / "generate_sample_data.py"


@pytest.fixture(scope="module")
def landing(tmp_path_factory):
    """Run the real script with a stand-in for Spark and a temporary /Volumes folder."""
    root = tmp_path_factory.mktemp("volumes")
    base = root / "Volumes" / "fleetpulse_dev" / "landing"

    class FakeSpark:
        def sql(self, statement):
            (base / statement.rsplit(".", 1)[1]).mkdir(parents=True, exist_ok=True)

    class Builder:
        @staticmethod
        def getOrCreate():
            return FakeSpark()

    sql = types.ModuleType("pyspark.sql")
    sql.SparkSession = types.SimpleNamespace(builder=Builder)
    pyspark = types.ModuleType("pyspark")
    pyspark.sql = sql

    patched = root / "generate.py"
    patched.write_text(SCRIPT.read_text().replace('f"/Volumes/', f'f"{root}/Volumes/'))

    with pytest.MonkeyPatch.context() as mp:
        mp.setitem(sys.modules, "pyspark", pyspark)
        mp.setitem(sys.modules, "pyspark.sql", sql)
        mp.setattr(sys, "argv", ["generate.py"])
        runpy.run_path(str(patched))
    return base


def read_json(folder, pattern="*.json"):
    return [json.loads(line) for f in folder.glob(pattern) for line in f.open()]


def test_fuel_rows(landing):
    rows = [r for f in (landing / "fuel_cards").glob("*.csv") for r in csv.DictReader(f.open())]
    good = [r for r in rows if float(r["litres"]) > 0]
    assert len(rows) == 433
    assert len(rows) - len(good) == 3
    assert len({r["transaction_id"] for r in good}) == 416


def test_shipments(landing):
    changes = read_json(landing / "transport_cdc")
    latest = {}
    for r in sorted(changes, key=lambda r: r["change_ts"]):
        latest[r["shipment_id"]] = r["status"]
    assert len(changes) == 4200
    assert len(latest) == 2100
    assert list(latest.values()).count("FAILED") == 108


def test_scans_and_telematics(landing):
    readings = read_json(landing / "telematics")
    assert len(read_json(landing / "depot_scans")) == 4200
    assert len(readings) == 11520
    assert sum(r["lat"] is None for r in readings) == 53


def test_customers_and_contracts(landing):
    assert len(read_json(landing / "salesforce_sim", "customers_*.json")) == 200
    assert len(read_json(landing / "salesforce_sim", "contracts_*.json")) == 200
