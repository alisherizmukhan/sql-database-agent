from fastapi import APIRouter, HTTPException

from app.schemas.models import QuestionRequest, QueryResponse
from app.services.query_service import ask


router = APIRouter()


@router.post("/ask", response_model=QueryResponse)
def ask_question(request: QuestionRequest):
    try:
        return ask(request.question)
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


@router.get("/health")
def health_check():
    return {"status": "healthy", "service": "SQL Database Agent"}
