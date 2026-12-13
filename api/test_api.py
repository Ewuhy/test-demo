import requests
from jsonschema import validate

BASE = "https://jsonplaceholder.typicode.com"
POST_SCHEMA = {
    "type": "object",
    "required": ["id", "title", "body", "userId"],
    "properties": {"id": {"type": "integer"}, "title": {"type": "string"}},
}

def test_get_post():
    r = requests.get(f"{BASE}/posts/1", timeout=10)
    assert r.status_code == 200
    validate(r.json(), POST_SCHEMA)

def test_unknown_post_returns_404():
    r = requests.get(f"{BASE}/posts/999999", timeout=10)
    assert r.status_code == 404