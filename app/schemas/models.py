from pydantic import BaseModel
from typing import Any


class QuestionRequest(BaseModel):
    question: str


class QueryResponse(BaseModel):
    sql_query: str
    result: list[Any]
    answer: str
