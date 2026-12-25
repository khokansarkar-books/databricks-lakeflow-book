from utilities.geo import haversine_km


def test_london_to_birmingham_is_about_163_km():
    assert abs(haversine_km(51.5074, -0.1278, 52.4862, -1.8904) - 163) < 2


def test_same_point_is_zero():
    assert haversine_km(52.0, -1.0, 52.0, -1.0) == 0
