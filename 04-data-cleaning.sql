USE StudentPerformanceDB;
GO

-- 1. CHECK DUPLICATE STUDENT IDs
SELECT
    student_id,
    COUNT(*) AS total_records
FROM dbo.students
GROUP BY student_id
HAVING COUNT(*) > 1;


-- 2. CHECK DUPLICATE STUDENT NAMES
SELECT
    student_name,
    COUNT(*) AS total_records
FROM dbo.students
GROUP BY student_name
HAVING COUNT(*) > 1;


-- 3. CHECK NULL VALUES
SELECT *
FROM dbo.students
WHERE student_id IS NULL
   OR student_name IS NULL
   OR gender IS NULL
   OR major IS NULL
   OR enrollment_year IS NULL;


-- 4. CHECK EMPTY STUDENT NAMES
SELECT *
FROM dbo.students
WHERE LTRIM(RTRIM(student_name)) = '';


-- 5. CHECK INCONSISTENT GENDER VALUES
SELECT DISTINCT gender
FROM dbo.students;


-- 6. CHECK INCONSISTENT MAJOR VALUES
SELECT DISTINCT major
FROM dbo.students;


-- 7. CHECK INVALID ENROLLMENT YEAR
SELECT *
FROM dbo.students
WHERE enrollment_year < 2000
    OR enrollment_year > YEAR(GETDATE())
    OR enrollment_year IS NULL;


-- 8. CHECK DUPLICATE COURSE IDs
SELECT
    course_id,
    COUNT(*) AS total_records
FROM dbo.courses
GROUP BY course_id
HAVING COUNT(*) > 1;


-- 9. CHECK INVALID COURSE CREDITS
SELECT *
FROM dbo.courses
WHERE credits <= 0
    OR credits IS NULL;


-- 10. CHECK DATA SUMMARY
SELECT
    COUNT(*) AS total_students,
    COUNT(DISTINCT student_id) AS unique_student_ids,
    COUNT(DISTINCT student_name) AS unique_student_names
FROM dbo.students;

-- 11. CHECK INVALID STUDENT ENROLLMENTS

SELECT
    e.enrollment_id,
    e.student_id
FROM dbo.enrollments e
LEFT JOIN dbo.students s
    ON e.student_id = s.student_id
WHERE s.student_id IS NULL;

-- 12. CHECK INVALID COURSE ENROLLMENTS

SELECT
    e.enrollment_id,
    e.course_id
FROM dbo.enrollments e
LEFT JOIN dbo.courses c
    ON e.course_id = c.course_id
WHERE c.course_id IS NULL;

-- 13. CHECK INVALID GRADE REFERENCES

SELECT
    g.grade_id,
    g.enrollment_id
FROM dbo.grades g
LEFT JOIN dbo.enrollments e
    ON g.enrollment_id = e.enrollment_id
WHERE e.enrollment_id IS NULL;

-- 14. CHECK INVALID SCORE RANGE

SELECT
    grade_id,
    enrollment_id,
    score
FROM dbo.grades
WHERE score < 0
    OR score > 100
    OR score IS NULL;

-- 15. CHECK DUPLICATE ENROLLMENTS

SELECT
    student_id,
    course_id,
    semester,
    academic_year,
    COUNT(*) AS total_records
FROM dbo.enrollments
GROUP BY
    student_id,
    course_id,
    semester,
    academic_year
HAVING COUNT(*) > 1;