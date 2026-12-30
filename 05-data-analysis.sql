USE StudentPerformanceDB;
GO

-- 1. DISPLAY ALL STUDENTS
SELECT *
FROM dbo.students;


-- 2. COUNT TOTAL STUDENTS
SELECT
    COUNT(*) AS total_students
FROM dbo.students;


-- 3. COUNT STUDENTS BY MAJOR
SELECT
    major,
    COUNT(*) AS total_students
FROM dbo.students
GROUP BY major
ORDER BY total_students DESC;


-- 4. COUNT STUDENTS BY ENROLLMENT YEAR
SELECT
    enrollment_year,
    COUNT(*) AS total_students
FROM dbo.students
GROUP BY enrollment_year
ORDER BY enrollment_year;


-- 5. DISPLAY ALL COURSES
SELECT *
FROM dbo.courses;


-- 6. COUNT TOTAL COURSES
SELECT
    COUNT(*) AS total_courses
FROM dbo.courses;


-- 7. ANALYZE COURSE CREDITS
SELECT
    AVG(CAST(credits AS DECIMAL(10,2))) AS average_credits,
    MIN(credits) AS minimum_credits,
    MAX(credits) AS maximum_credits
FROM dbo.courses;


-- 8. DISPLAY STUDENTS AND THEIR ENROLLMENT YEAR
SELECT
    student_name,
    major,
    enrollment_year
FROM dbo.students
ORDER BY enrollment_year DESC;

-- 9. CHECK ENROLLMENTS DATA
SELECT *
FROM dbo.enrollments;


-- 10. CHECK GRADES DATA
SELECT *
FROM dbo.grades;


-- 11. COUNT ENROLLMENTS
SELECT COUNT(*) AS total_enrollments
FROM dbo.enrollments;

-- 12. COUNT GRADES
SELECT COUNT(*) AS total_grades
FROM dbo.grades;

-- 13. STUDENT COURSE ENROLLMENT ANALYSIS

SELECT
    s.student_name,
    s.major,
    c.course_name,
    c.credits,
    e.semester,
    e.academic_year
FROM dbo.students s
INNER JOIN dbo.enrollments e
    ON s.student_id = e.student_id
INNER JOIN dbo.courses c
    ON e.course_id = c.course_id
ORDER BY s.student_name ASC;

-- 14. STUDENT ACADEMIC PERFORMANCE ANALYSIS

SELECT
    s.student_name,
    s.major,
    c.course_name,
    c.credits,
    e.semester,
    e.academic_year,
    g.score
FROM dbo.students s
INNER JOIN dbo.enrollments e
    ON s.student_id = e.student_id
INNER JOIN dbo.courses c
    ON e.course_id = c.course_id
INNER JOIN dbo.grades g
    ON e.enrollment_id = g.enrollment_id
ORDER BY g.score DESC;

-- 15. AVERAGE SCORE PER STUDENT

SELECT
    s.student_name,
    s.major,
    COUNT(g.grade_id) AS total_grades,
    ROUND(AVG(g.score), 2) AS average_score
FROM dbo.students s
INNER JOIN dbo.enrollments e
    ON s.student_id = e.student_id
INNER JOIN dbo.grades g
    ON e.enrollment_id = g.enrollment_id
GROUP BY
    s.student_id,
    s.student_name,
    s.major
ORDER BY average_score DESC;

-- 16. AVERAGE SCORE PER COURSE

SELECT
    c.course_name,
    COUNT(DISTINCT e.student_id) AS total_students,
    CAST(AVG(g.score) AS DECIMAL(10,2)) AS average_score,
    MAX(g.score) AS highest_score,
    MIN(g.score) AS lowest_score
FROM dbo.courses c
INNER JOIN dbo.enrollments e
    ON c.course_id = e.course_id
INNER JOIN dbo.grades g
    ON e.enrollment_id = g.enrollment_id
GROUP BY
    c.course_id,
    c.course_name
ORDER BY average_score DESC;

-- 17. OVERALL ACADEMIC PERFORMANCE

SELECT
    COUNT(DISTINCT e.student_id) AS total_students,
    COUNT(g.grade_id) AS total_grades,
    CAST(AVG(g.score) AS DECIMAL(10,2)) AS average_score,
    MAX(g.score) AS highest_score,
    MIN(g.score) AS lowest_score,
    MAX(g.score) - MIN(g.score) AS score_range
FROM dbo.enrollments e
INNER JOIN dbo.grades g
    ON e.enrollment_id = g.enrollment_id;

-- 18. STUDENT GRADE CLASSIFICATION

SELECT
    s.student_name,
    c.course_name,
    g.score,
    CASE
        WHEN g.score IS NULL THEN 'Not Graded'
        WHEN g.score >= 90 THEN 'A'
        WHEN g.score >= 80 THEN 'B'
        WHEN g.score >= 70 THEN 'C'
        WHEN g.score >= 60 THEN 'D'
        ELSE 'F'
    END AS letter_grade
FROM dbo.students s
INNER JOIN dbo.enrollments e
    ON s.student_id = e.student_id
INNER JOIN dbo.courses c
    ON e.course_id = c.course_id
INNER JOIN dbo.grades g
    ON e.enrollment_id = g.enrollment_id
ORDER BY g.score DESC;

-- 19. HIGH-PERFORMING STUDENTS

SELECT
    s.student_name,
    s.major,
    CAST(AVG(g.score) AS DECIMAL(10,2)) AS average_score
FROM dbo.students s
INNER JOIN dbo.enrollments e
    ON s.student_id = e.student_id
INNER JOIN dbo.grades g
    ON e.enrollment_id = g.enrollment_id
GROUP BY
    s.student_id,
    s.student_name,
    s.major
HAVING AVG(g.score) >= 85
ORDER BY average_score DESC;

-- 20. STUDENTS ABOVE OVERALL AVERAGE

SELECT
    s.student_name,
    s.major,
    CAST(AVG(g.score) AS DECIMAL(10,2)) AS average_score
FROM dbo.students s
INNER JOIN dbo.enrollments e
    ON s.student_id = e.student_id
INNER JOIN dbo.grades g
    ON e.enrollment_id = g.enrollment_id
GROUP BY
    s.student_id,
    s.student_name,
    s.major
HAVING AVG(g.score) > (
    SELECT AVG(score)
    FROM dbo.grades
)
ORDER BY average_score DESC;

-- 21. STUDENT PERFORMANCE RANKING

SELECT
    s.student_name,
    s.major,
    CAST(AVG(g.score) AS DECIMAL(10,2)) AS average_score,
    RANK() OVER (
        ORDER BY AVG(g.score) DESC
    ) AS student_rank
FROM dbo.students s
INNER JOIN dbo.enrollments e
    ON s.student_id = e.student_id
INNER JOIN dbo.grades g
    ON e.enrollment_id = g.enrollment_id
GROUP BY
    s.student_id,
    s.student_name,
    s.major
ORDER BY student_rank ASC;

-- 22. STUDENT PERFORMANCE CLASSIFICATION

SELECT
    s.student_name,
    s.major,
    CAST(AVG(g.score) AS DECIMAL(10,2)) AS average_score,
    CASE
        WHEN AVG(g.score) >= 90 THEN 'Excellent'
        WHEN AVG(g.score) >= 80 THEN 'Good'
        WHEN AVG(g.score) >= 70 THEN 'Average'
        ELSE 'Needs Improvement'
    END AS performance_category
FROM dbo.students s
INNER JOIN dbo.enrollments e
    ON s.student_id = e.student_id
INNER JOIN dbo.grades g
    ON e.enrollment_id = g.enrollment_id
GROUP BY
    s.student_id,
    s.student_name,
    s.major
ORDER BY average_score DESC;

-- 23. STUDENT PERFORMANCE DISTRIBUTION

;WITH StudentPerformance AS (
    SELECT
        s.student_id,
        CASE
            WHEN AVG(g.score) >= 90 THEN 'Excellent'
            WHEN AVG(g.score) >= 80 THEN 'Good'
            WHEN AVG(g.score) >= 70 THEN 'Average'
            ELSE 'Needs Improvement'
        END AS performance_category
    FROM dbo.students s
    INNER JOIN dbo.enrollments e
        ON s.student_id = e.student_id
    INNER JOIN dbo.grades g
        ON e.enrollment_id = g.enrollment_id
    GROUP BY s.student_id
    HAVING COUNT(g.score) > 0
)
SELECT
    performance_category,
    COUNT(*) AS total_students,
    CAST(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM StudentPerformance)
        AS DECIMAL(10,2)
    ) AS percentage
FROM StudentPerformance
GROUP BY performance_category
ORDER BY total_students DESC, performance_category ASC;

-- 24. STUDENT SCORE COMPARISON

;WITH StudentAverage AS (
    SELECT
        s.student_id,
        s.student_name,
        AVG(g.score) AS average_score
    FROM dbo.students s
    INNER JOIN dbo.enrollments e
        ON s.student_id = e.student_id
    INNER JOIN dbo.grades g
        ON e.enrollment_id = g.enrollment_id
    GROUP BY
        s.student_id,
        s.student_name
    HAVING COUNT(g.score) > 0
),
OverallAverage AS (
    SELECT AVG(score) AS overall_average
    FROM dbo.grades
)
SELECT
    s.student_name,
    CAST(s.average_score AS DECIMAL(10,2)) AS average_score,
    CAST(o.overall_average AS DECIMAL(10,2)) AS overall_average,
    CAST(
        s.average_score - o.overall_average
        AS DECIMAL(10,2)
    ) AS score_difference
FROM StudentAverage s
CROSS JOIN OverallAverage o
ORDER BY score_difference DESC;

-- 25. ACADEMIC PERFORMANCE KPI SUMMARY

SELECT
    (SELECT COUNT(*) FROM dbo.students) AS total_students,
    (SELECT COUNT(*) FROM dbo.courses) AS total_courses,
    (SELECT COUNT(*) FROM dbo.enrollments) AS total_enrollments,
    COUNT(score) AS total_grades,
    CAST(AVG(score) AS DECIMAL(10,2)) AS average_score,
    MAX(score) AS highest_score,
    MIN(score) AS lowest_score,
    SUM(CASE
        WHEN score >= 70 THEN 1
        ELSE 0
    END) AS passed_grades,
    SUM(CASE
        WHEN score < 70 THEN 1
        ELSE 0
    END) AS failed_grades,
    CAST(
        SUM(CASE WHEN score >= 70 THEN 1 ELSE 0 END)
        * 100.0 / NULLIF(COUNT(score), 0)
        AS DECIMAL(10,2)
    ) AS pass_rate
FROM dbo.grades;