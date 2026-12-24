# Hospital Patient & Revenue Operations Analysis (SQL)

## Project Overview
A multi-table relational SQL project analyzing hospital appointment trends, department-wise revenue, senior citizen healthcare spending, and appointment cancellation rates.

## SQL Concepts Demonstrated
- **Multi-Table Joins:** `INNER JOIN` and `LEFT JOIN` (identifying inactive patients with `IS NULL`).
- **Conditional Aggregation:** `CASE WHEN` statements to compare completed vs. cancelled/no-show visits.
- **Filtering & Grouping:** `WHERE`, `GROUP BY`, `SUM()`, `COUNT()`, and `ORDER BY`.

## Key Insights
1. **Top Revenue Department:** Cardiology generated the highest overall revenue with zero cancellations.
2. **Operational Leakage:** Dermatology and Orthopedics experienced higher cancellation/no-show rates, highlighting a need for automated SMS appointment reminders.
