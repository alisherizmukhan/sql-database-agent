from decimal import Decimal
from datetime import date, datetime
from typing import Any

import sqlalchemy

from app.agents.sql_agent import build_agent
from app.database.connection import engine


_agent = None

DANGEROUS_KEYWORDS = ["insert", "update", "delete", "drop", "alter", "truncate", "create"]


def get_agent():
    global _agent
    if _agent is None:
        _agent = build_agent()
    return _agent


def _is_safe_query(sql: str) -> bool:
    lower = sql.lower()
    return not any(keyword in lower for keyword in DANGEROUS_KEYWORDS)


def _serialize(value: Any) -> Any:
    if isinstance(value, Decimal):
        return float(value)
    if isinstance(value, (date, datetime)):
        return value.isoformat()
    return value


def _run_query(sql: str) -> list[dict[str, Any]]:
    with engine.connect() as conn:
        result = conn.execute(sqlalchemy.text(sql))
        columns = list(result.keys())
        rows = result.fetchall()
        return [{col: _serialize(val) for col, val in zip(columns, row)} for row in rows]


def _extract_sql(intermediate_steps: list) -> str:
    for action, _ in intermediate_steps:
        if hasattr(action, "tool") and action.tool == "sql_db_query":
            tool_input = action.tool_input
            if isinstance(tool_input, dict):
                return tool_input.get("query", "")
            return str(tool_input)
    return ""


def ask(question: str) -> dict:
    agent = get_agent()
    response = agent.invoke({"input": question})

    sql_query = _extract_sql(response.get("intermediate_steps", []))
    answer = response.get("output", "")

    result = []
    if sql_query:
        if not _is_safe_query(sql_query):
            return {
                "sql_query": sql_query,
                "result": [],
                "answer": "Query blocked: only SELECT statements are allowed.",
            }
        try:
            result = _run_query(sql_query)
        except Exception as e:
            result = [{"error": str(e)}]

    return {
        "sql_query": sql_query,
        "result": result,
        "answer": answer,
    }
