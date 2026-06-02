# NSW ECEC Program Performance Database & Equity Queries (SQL)

A relational database and analytical SQL queries for monitoring early childhood
(ECEC) program performance and **equity across socio-economic bands** —
demonstrating CTEs, CASE logic, conditional aggregation, and ranking window functions.

> **Tooling:** Standard SQL (MySQL, Microsoft SQL Server, PostgreSQL, SQLite).
> CTEs · CASE · window functions (RANK) · equity comparison · KPI flagging.

## What it demonstrates
- **Database design:** `service` and `performance` tables with keys, capturing
  services, their SEIFA disadvantage band, and quarterly metrics.
- **Advanced analytical SQL:** equity comparison across SEIFA bands, quality-mix
  analysis with conditional aggregation, a CTE-based trend, a `RANK()` window
  function, and `CASE`-based status flagging for follow-up.

## Files
```
├── README.md
├── 01_schema.sql            # CREATE TABLE statements
├── 02_sample_data.sql       # INSERT statements (illustrative)
└── 03_analysis_queries.sql  # 5 analytical queries with comments
```

## Queries included
1. Average attendance by SEIFA band (equity view).
2. Quality-rating mix by SEIFA band (**CASE + conditional aggregation**).
3. Attendance trend over quarters (**CTE**).
4. Services ranked by attendance within each region (**RANK window function**).
5. Services below the 80% attendance target, flagged High concern / Monitor (**CASE**).

## Key insight (illustrative)
Attendance follows a clear socio-economic gradient — ~90% in the most advantaged
band vs ~78% in the most disadvantaged — quantifying the equity gap and flagging
the specific services that need follow-up.

## How to run
```sql
-- 1) run 01_schema.sql   2) run 02_sample_data.sql   3) run 03_analysis_queries.sql
```
All statements use ANSI-standard SQL and have been verified to execute.

## About the data
Simulated, illustrative only; mirrors ECEC service/performance reporting
(ACECQA, ABS, SEIFA). Not official statistics.

## Tools & techniques
SQL · schema design · CTEs · CASE logic · conditional aggregation · window
functions (RANK) · equity analysis · KPI / status flagging.
