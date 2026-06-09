# API Reference

Base URL: `http://localhost:8000`

---

## POST /ask

Ask a natural language question about the school database.

**Request body:**

```json
{
  "question": "Show top 10 students by GPA"
}
```

**Response:**

```json
{
  "sql_query": "SELECT s.first_name, s.last_name, ROUND(AVG(g.grade), 2) AS gpa FROM students s JOIN grades g ON s.id = g.student_id GROUP BY s.id, s.first_name, s.last_name ORDER BY gpa DESC LIMIT 10",
  "result": [
    { "first_name": "Emma", "last_name": "Wilson", "gpa": 3.94 },
    { "first_name": "James", "last_name": "Chen",   "gpa": 3.93 }
  ],
  "answer": "The top 10 students by GPA are Emma Wilson (3.94), James Chen (3.93), ..."
}
```

**Error response (500):**

```json
{
  "detail": "Error message here"
}
```

---

## GET /health

Check if the service is running.

**Response:**

```json
{
  "status": "healthy",
  "service": "SQL Database Agent"
}
```

---

## Example Questions

| Question | What it does |
|---|---|
| Show top 10 students by GPA | Joins students + grades, averages grades |
| How many students are in each major? | GROUP BY major |
| Which course has the highest average grade? | Joins courses + grades |
| List all students enrolled in 2023 | Filters by enrollment_date |
| Who got an A in CS101? | Filters grade = 4.0 for course CS101 |
| What is the average GPA for Computer Science students? | Filters by major |
