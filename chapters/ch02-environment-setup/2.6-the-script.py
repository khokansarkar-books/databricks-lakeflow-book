# Mastering Databricks Lakeflow | Section 2.6 Generating FleetPulse Sample Data | The script

# FleetPulse sample data generator
# Run in a Databricks notebook or Python file on serverless compute.
import csv, json, math, random
from datetime import datetime, timedelta
from pathlib import Path

import argparse
from pyspark.sql import SparkSession

parser = argparse.ArgumentParser()
parser.add_argument("--catalog", default="fleetpulse_dev")
CATALOG = parser.parse_known_args()[0].catalog   # notebook arguments are ignored
if CATALOG.endswith("_prod"):
    raise SystemExit("Refusing to write sample data to a production catalog")

spark = SparkSession.builder.getOrCreate()
random.seed(42)  # same data every run

VOLUMES = ["salesforce_sim", "transport_cdc", "fuel_cards", "depot_scans", "telematics"]
for vol in VOLUMES:
    spark.sql(f"CREATE VOLUME IF NOT EXISTS {CATALOG}.landing.{vol}")

BASE = Path(f"/Volumes/{CATALOG}/landing")
REGIONS = ["North", "South", "East", "West"]
TRUCKS = [f"TRK-{i:03d}" for i in range(1, 41)]            # 40 trucks
DEPOTS = [f"DEP-{r[0]}{i}" for r in REGIONS for i in (1, 2)]  # 8 depots
CUSTOMERS = [f"CUST-{i:04d}" for i in range(1, 201)]       # 200 customers
START = datetime(2026, 11, 1)
DAYS = 7


def write_json_lines(path, rows):
    with open(path, "w") as f:
        for row in rows:
            f.write(json.dumps(row) + "\n")


# 1. Salesforce: customers and contracts
customers = [{
    "customer_id": c,
    "name": f"Customer {c[-4:]}",
    "region": random.choice(REGIONS),
    "tier": random.choice(["Standard", "Priority", "Express"]),
    "last_modified": START.isoformat(),
} for c in CUSTOMERS]
write_json_lines(BASE / "salesforce_sim" / "customers_20261101.json", customers)

PROMISE = {"Standard": 72, "Priority": 48, "Express": 24}  # promised hours
contracts = [{
    "contract_id": f"CON-{i:05d}",
    "customer_id": c["customer_id"],
    "promised_hours": PROMISE[c["tier"]],
    "rate_per_km": round(random.uniform(1.1, 2.4), 2),
    "valid_from": START.date().isoformat(),
} for i, c in enumerate(customers, 1)]
write_json_lines(BASE / "salesforce_sim" / "contracts_20261101.json", contracts)

# 2. Transport system: shipment inserts and updates as CDC records
changes_by_day, scans_by_day = {}, {}
seq = 0
for d in range(DAYS):
    day = START + timedelta(days=d)
    for _ in range(300):
        seq += 1
        created = day + timedelta(minutes=random.randint(0, 600))
        done = created + timedelta(hours=random.randint(6, 80))
        origin = random.choice(DEPOTS)
        base = {"shipment_id": f"SHP-{seq:06d}",
                "customer_id": random.choice(CUSTOMERS),
                "truck_id": random.choice(TRUCKS),
                "origin_depot": origin,
                "created_at": created.isoformat()}
        final = random.choices(["DELIVERED", "FAILED"], weights=[95, 5])[0]
        for op, status, ts in [("INSERT", "CREATED", created), ("UPDATE", final, done)]:
            changes_by_day.setdefault(ts.date(), []).append(
                {**base, "status": status, "op": op, "change_ts": ts.isoformat()})
        # 4. Depot scans: one LOAD and one UNLOAD per shipment
        for scan, ts, depot in [("LOAD", created + timedelta(minutes=30), origin),
                                ("UNLOAD", done, random.choice(DEPOTS))]:
            scans_by_day.setdefault(ts.date(), []).append(
                {"scan_id": f"{base['shipment_id']}-{scan}",
                 "shipment_id": base["shipment_id"], "scan_type": scan,
                 "depot_id": depot, "scan_ts": ts.isoformat()})

for day, rows in changes_by_day.items():
    write_json_lines(BASE / "transport_cdc" / f"shipments_{day:%Y%m%d}.json", rows)
for day, rows in scans_by_day.items():
    write_json_lines(BASE / "depot_scans" / f"scans_{day:%Y%m%d}.json", rows)

# 3. Fuel cards: one CSV per day, with a few planted errors
FUEL_COLS = ["transaction_id", "truck_id", "station", "litres", "price_per_litre", "purchased_at"]
tx = 0
for d in range(DAYS):
    day = START + timedelta(days=d)
    rows = []
    for truck in TRUCKS:
        for _ in range(random.randint(1, 2)):
            tx += 1
            litres = round(random.uniform(80, 400), 1)
            if random.random() < 0.01:
                litres = -litres                     # planted error
            rows.append([f"FT-{tx:07d}", truck, f"STN-{random.randint(1, 60):02d}", litres,
                         round(random.uniform(1.45, 1.85), 3),
                         (day + timedelta(minutes=random.randint(0, 1439))).isoformat()])
    rows += random.sample(rows, 2)                   # planted duplicates
    with open(BASE / "fuel_cards" / f"fuel_{day:%Y%m%d}.csv", "w", newline="") as f:
        writer = csv.writer(f)
        writer.writerow(FUEL_COLS)
        writer.writerows(rows)

# 5. Telematics: a reading every 5 minutes for each truck, for one day
pos = {t: [random.uniform(51.0, 54.0), random.uniform(-3.0, 0.5)] for t in TRUCKS}
for hour in range(24):
    rows = []
    for minute in range(0, 60, 5):
        ts = START + timedelta(hours=hour, minutes=minute)
        for t in TRUCKS:
            heading = random.uniform(0, 2 * math.pi)
            pos[t][0] += 0.01 * math.cos(heading)
            pos[t][1] += 0.01 * math.sin(heading)
            missing = random.random() < 0.005        # planted error
            rows.append({"truck_id": t, "reading_ts": ts.isoformat(),
                         "lat": None if missing else round(pos[t][0], 5),
                         "lon": None if missing else round(pos[t][1], 5),
                         "speed_kmh": round(random.uniform(0, 95), 1),
                         "engine_temp_c": round(random.uniform(80, 105), 1)})
    write_json_lines(BASE / "telematics" / f"readings_20261101_{hour:02d}.json", rows)

print("FleetPulse sample data written to", BASE)
