from unittest.mock import patch

import pytest
from fastapi.testclient import TestClient

from app.main import app

client = TestClient(app)


def test_health_check():
    response = client.get("/health")
    assert response.status_code == 200
    data = response.json()
    assert data["status"] == "healthy"
    assert data["service"] == "SQL Database Agent"


@patch("app.api.routes.ask")
def test_ask_returns_correct_shape(mock_ask):
    mock_ask.return_value = {
        "sql_query": "SELECT * FROM students ORDER BY id LIMIT 10",
        "result": [{"id": 1, "first_name": "Emma", "last_name": "Wilson"}],
        "answer": "Here are the top 10 students.",
    }

    response = client.post("/ask", json={"question": "Show me 10 students"})

    assert response.status_code == 200
    data = response.json()
    assert "sql_query" in data
    assert "result" in data
    assert "answer" in data
    assert isinstance(data["result"], list)


@patch("app.api.routes.ask")
def test_ask_empty_question_still_works(mock_ask):
    mock_ask.return_value = {
        "sql_query": "",
        "result": [],
        "answer": "I could not understand the question.",
    }

    response = client.post("/ask", json={"question": ""})
    assert response.status_code == 200


def test_ask_missing_question_field_returns_422():
    response = client.post("/ask", json={})
    assert response.status_code == 422


@patch("app.api.routes.ask")
def test_ask_internal_error_returns_500(mock_ask):
    mock_ask.side_effect = RuntimeError("Database connection failed")

    response = client.post("/ask", json={"question": "How many students?"})
    assert response.status_code == 500
    assert "Database connection failed" in response.json()["detail"]
