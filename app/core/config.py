from pydantic_settings import BaseSettings


class Settings(BaseSettings):
    DATABASE_URL: str = "postgresql://postgres:postgres@localhost:5432/school_db"

    OPENROUTER_API_KEY: str = ""
    OPENROUTER_BASE_URL: str = "https://openrouter.ai/api/v1"

    LLM_PROVIDER: str = "openrouter"
    LLM_MODEL: str = "deepseek/deepseek-chat-v3"

    model_config = {"env_file": ".env"}


settings = Settings()


def validate_startup() -> None:
    if not settings.OPENROUTER_API_KEY:
        raise RuntimeError(
            "\n"
            "========================================\n"
            "  Missing required environment variable\n"
            "========================================\n"
            "  OPENROUTER_API_KEY is not set.\n\n"
            "  Steps to fix:\n"
            "  1. Go to https://openrouter.ai/keys\n"
            "  2. Create a free account and generate an API key\n"
            "  3. Add this line to your .env file:\n"
            "     OPENROUTER_API_KEY=your_key_here\n"
            "========================================"
        )
