from contextlib import asynccontextmanager

from fastapi import FastAPI

from app.api.routes import router
from app.core.config import validate_startup


@asynccontextmanager
async def lifespan(app: FastAPI):
    validate_startup()
    yield


app = FastAPI(
    title="SQL Database Agent",
    description="An AI agent that answers natural language questions by querying a PostgreSQL database.",
    version="1.0.0",
    lifespan=lifespan,
)

app.include_router(router)
