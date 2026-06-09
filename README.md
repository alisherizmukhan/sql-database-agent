# SQL Database Agent

An AI agent that answers natural language questions by querying a PostgreSQL database.
Built with FastAPI, LangChain, OpenRouter, and PostgreSQL.

---

## Quick Start

### 1. Get an OpenRouter API key

1. Go to [https://openrouter.ai/keys](https://openrouter.ai/keys)
2. Create a free account
3. Click **Create Key** and copy your key

OpenRouter gives you access to hundreds of models (DeepSeek, Llama, Qwen, Mistral, and more)
through a single API key. Many models have free tiers.

### 2. Configure environment

```bash
cp .env.example .env
# Open .env and paste your API key
```

Your `.env` file should look like this:

```env
OPENROUTER_API_KEY=sk-or-v1-...
OPENROUTER_BASE_URL=https://openrouter.ai/api/v1

LLM_PROVIDER=openrouter
LLM_MODEL=deepseek/deepseek-chat-v3

DATABASE_URL=postgresql://postgres:postgres@localhost:5432/school_db
```

### 3. Run with Docker

```bash
docker-compose up --build
```

The API will be available at `http://localhost:8000`.

### 4. Ask a question

```bash
curl -X POST http://localhost:8000/ask \
  -H "Content-Type: application/json" \
  -d '{"question": "Show top 10 students by GPA"}'
```

---

## Switching Models

Change `LLM_MODEL` in your `.env` file — no code changes needed.

| Model | Best for | Cost |
|---|---|---|
| `deepseek/deepseek-chat-v3` | SQL tasks, fast, cheap | Very low |
| `qwen/qwen3-32b` | Strong reasoning | Low |
| `meta-llama/llama-3.3-70b-instruct` | Open-source alternative | Low |
| `openai/gpt-4o-mini` | Reliable, well-tested | Low |
| `anthropic/claude-3-5-haiku` | Fast and accurate | Low-medium |

Browse all available models at [https://openrouter.ai/models](https://openrouter.ai/models).

Example — switch to Llama:
```env
LLM_MODEL=meta-llama/llama-3.3-70b-instruct
```

---

## Running Locally (without Docker)

### Prerequisites

- Python 3.12+
- PostgreSQL running locally

### Setup

```bash
# Create virtual environment
python -m venv venv
source venv/bin/activate      # Linux/Mac
venv\Scripts\activate         # Windows

# Install dependencies
pip install -r requirements.txt

# Set up environment variables
cp .env.example .env
# Edit .env with your values

# Create database and load schema + seed data
psql -U postgres -c "CREATE DATABASE school_db;"
psql -U postgres -d school_db -f sql/schema.sql
psql -U postgres -d school_db -f sql/seed.sql

# Start the server
uvicorn app.main:app --reload
```

---

## Architecture

```
User Question (HTTP POST /ask)
        │
        ▼
   FastAPI Route
        │
        ▼
  QueryService.ask()
        │
        ▼
  LangChain Agent  ←── OpenRouter API (LLM_MODEL from .env)
  ┌─────────────────────────────────┐
  │  1. List available tables       │
  │  2. Get table schema            │
  │  3. Generate SQL query          │
  │  4. Execute SQL query           │
  │  5. Produce natural language    │
  │     answer                      │
  └─────────────────────────────────┘
        │
        ▼
  Re-execute SQL with SQLAlchemy
  (to get structured JSON results
   with column names)
        │
        ▼
  Return: sql_query + result + answer
```

### Component breakdown

| File | Role |
|------|------|
| `app/main.py` | FastAPI app entry point + startup validation |
| `app/core/config.py` | All settings read from `.env` |
| `app/api/routes.py` | HTTP endpoints |
| `app/agents/sql_agent.py` | Builds the LangChain agent with SQL tools |
| `app/services/query_service.py` | Orchestrates agent + SQL execution |
| `app/database/connection.py` | SQLAlchemy engine |
| `app/schemas/models.py` | Pydantic request/response models |
| `sql/schema.sql` | Database tables |
| `sql/seed.sql` | Sample data |

---

## Database Schema

```
students
├── id (PK)
├── first_name
├── last_name
├── email (UNIQUE)
├── enrollment_date
└── major

courses
├── id (PK)
├── course_name
├── course_code (UNIQUE)
├── credits
└── department

grades
├── id (PK)
├── student_id (FK → students)
├── course_id  (FK → courses)
├── grade      (0.0 – 4.0)
├── semester
└── year
```

---

## API Endpoints

| Method | Path | Description |
|--------|------|-------------|
| POST | `/ask` | Ask a natural language question |
| GET | `/health` | Health check |

See `docs/api.md` for full request/response examples.

---

## Example Questions

```
"Show top 10 students by GPA"
"How many students are enrolled in each major?"
"Which course has the highest average grade?"
"List all Computer Science students"
"Who scored a 4.0 in CS101?"
"What is the average GPA for Physics students?"
"How many courses does each department offer?"
```

---

## Running Tests

```bash
pytest tests/ -v
```

Tests use a dummy API key automatically via `tests/conftest.py` — no real OpenRouter key needed to run the test suite.

---

## Environment Variables

| Variable | Description | Default |
|----------|-------------|---------|
| `OPENROUTER_API_KEY` | Your OpenRouter API key | **(required)** |
| `OPENROUTER_BASE_URL` | OpenRouter API base URL | `https://openrouter.ai/api/v1` |
| `LLM_PROVIDER` | LLM provider identifier | `openrouter` |
| `LLM_MODEL` | Model name to use | `deepseek/deepseek-chat-v3` |
| `DATABASE_URL` | PostgreSQL connection string | `postgresql://postgres:postgres@localhost:5432/school_db` |

---

## Tech Stack

- **FastAPI** — Web framework
- **LangChain** — Agent framework and SQL tools
- **OpenRouter** — LLM provider (access to DeepSeek, Llama, Qwen, and more)
- **PostgreSQL** — Database
- **SQLAlchemy** — Database connection and query execution
- **Pydantic** — Data validation
- **Docker / Docker Compose** — Containerization
