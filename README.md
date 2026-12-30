# Student Performance Analysis

## Overview

A SQL-based data analysis project designed to evaluate student academic performance, course enrollments, and grade distributions using a relational database.

## Tools & Technologies

- Microsoft SQL Server
- SQL (T-SQL)
- Visual Studio Code

## SQL Skills

- Joins and Aggregate Functions
- GROUP BY and HAVING
- Subqueries and CTEs
- CASE Statements
- Window Functions
- Data Cleaning and Validation

## Project Highlights

- Designed a relational database with four interconnected tables.
- Developed 25 analytical SQL queries.
- Implemented 15 data quality and validation queries.
- Analyzed student rankings and academic performance.

## Database Schema

```mermaid
erDiagram
    students ||--o{ enrollments : registers
    courses ||--o{ enrollments : includes
    enrollments ||--o{ grades : receives

    students {
        INT student_id PK
        VARCHAR(100) student_name
        VARCHAR(10) gender
        VARCHAR(100) major
        INT enrollment_year
    }

    courses {
        INT course_id PK
        VARCHAR(100) course_name
        INT credits
    }

    enrollments {
        INT enrollment_id PK
        INT student_id FK
        INT course_id FK
        INT semester
        VARCHAR(20) academic_year
    }

    grades {
        INT grade_id PK
        INT enrollment_id FK
        DECIMAL score
    }
```



## Key Findings

| Metric | Result |
|---|---:|
| Total Students | 4 |
| Total Courses | 4 |
| Average Score | 85.50 |
| Highest Score | 90.00 |
| Lowest Score | 78.50 |
| Pass Rate (Score >= 70) | 100% |

This project uses a small sample dataset for educational and portfolio purposes.

## Author

Alfathir Khalifa  
Computer Science Student — BINUS University
