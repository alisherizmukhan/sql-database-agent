from langchain_community.utilities import SQLDatabase
from langchain_community.agent_toolkits import SQLDatabaseToolkit
from langchain_openai import ChatOpenAI
from langchain.agents import create_openai_tools_agent, AgentExecutor
from langchain_core.prompts import ChatPromptTemplate, MessagesPlaceholder

from app.core.config import settings


SYSTEM_PROMPT = """You are a helpful assistant that answers questions about a school database.
You have tools to explore the database schema and run SQL queries.

Follow this process for every question:
1. Use the list tables tool to see what tables exist
2. Use the schema tool to understand the relevant table structure
3. Write and run a SQL SELECT query to get the answer
4. Return a clear, human-readable answer based on the results

Important rules:
- Only use SELECT statements, never INSERT, UPDATE, DELETE, or DROP
- If a query returns an error, fix it and try again
- Always explain your answer in plain English"""


def build_agent() -> AgentExecutor:
    db = SQLDatabase.from_uri(settings.DATABASE_URL)

    llm = ChatOpenAI(
        model=settings.LLM_MODEL,
        temperature=0,
        openai_api_key=settings.OPENROUTER_API_KEY,
        openai_api_base=settings.OPENROUTER_BASE_URL,
        default_headers={
            "HTTP-Referer": "https://github.com/sql-agent",
            "X-Title": "SQL Database Agent",
        },
    )

    toolkit = SQLDatabaseToolkit(db=db, llm=llm)
    tools = toolkit.get_tools()

    prompt = ChatPromptTemplate.from_messages([
        ("system", SYSTEM_PROMPT),
        ("human", "{input}"),
        MessagesPlaceholder("agent_scratchpad"),
    ])

    agent = create_openai_tools_agent(llm=llm, tools=tools, prompt=prompt)

    return AgentExecutor(
        agent=agent,
        tools=tools,
        verbose=True,
        return_intermediate_steps=True,
        handle_parsing_errors=True,
        max_iterations=10,
    )
