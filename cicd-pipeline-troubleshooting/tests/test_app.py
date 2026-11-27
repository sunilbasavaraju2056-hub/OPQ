import os
import sys
from pathlib import Path
os.environ.setdefault("APP_ENV", "test")
sys.path.insert(0, str(Path(__file__).parents[1] / "application"))
from app import app


def test_health():
    response = app.test_client().get("/health")
    assert response.status_code == 200
    assert response.get_json()["status"] == "healthy"


def test_info():
    response = app.test_client().get("/api/info")
    assert response.status_code == 200
    assert response.get_json()["name"]


def test_products():
    response = app.test_client().get("/api/products")
    assert response.status_code == 200
    assert len(response.get_json()["products"]) == 2
