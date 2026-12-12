from app import app


def test_homepage():
    client = app.test_client()
    response = client.get("/")
    assert response.status_code == 200
    assert b"ACS730 Lab 4 Optimized" in response.data


def test_health_check():
    client = app.test_client()
    response = client.get("/healthz")
    assert response.status_code == 200
