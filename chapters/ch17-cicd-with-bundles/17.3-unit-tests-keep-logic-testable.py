# Mastering Databricks Lakeflow | Section 17.3 Testing Pipelines | Unit tests: keep logic testable

# utilities/geo.py
import math


def haversine_km(lat1, lon1, lat2, lon2):
    la1, lo1, la2, lo2 = map(math.radians, (lat1, lon1, lat2, lon2))
    a = (math.sin((la2 - la1) / 2) ** 2
         + math.cos(la1) * math.cos(la2) * math.sin((lo2 - lo1) / 2) ** 2)
    return 2 * 6371 * math.asin(math.sqrt(a))


# tests/unit/test_geo.py
from utilities.geo import haversine_km


def test_london_to_birmingham_is_about_163_km():
    assert abs(haversine_km(51.5074, -0.1278, 52.4862, -1.8904) - 163) < 2


def test_same_point_is_zero():
    assert haversine_km(52.0, -1.0, 52.0, -1.0) == 0
