# Mastering Databricks Lakeflow | Section 5.4 Zerobus Ingest: Pushing Telematics into Delta | Step 3: Push records from the gateway

# pip install databricks-zerobus-ingest-sdk
import os
from zerobus.sdk.sync import ZerobusSdk
from zerobus.sdk.shared import TableProperties

sdk = ZerobusSdk(os.environ["ZEROBUS_ENDPOINT"], os.environ["DATABRICKS_HOST"])
stream = sdk.create_stream(
    os.environ["CLIENT_ID"],        # service principal application ID
    os.environ["CLIENT_SECRET"],    # its OAuth secret
    TableProperties("fleetpulse_prod.bronze.telematics_raw"),
)

try:
    for reading in receive_from_trucks():          # your gateway's own loop
        stream.ingest_record_offset({
            "truck_id": reading.truck_id,
            "reading_ts": reading.timestamp.isoformat(),
            "lat": reading.lat,
            "lon": reading.lon,
            "speed_kmh": reading.speed,
            "engine_temp_c": reading.engine_temp,
        })
finally:
    stream.close()                                  # flushes pending records
