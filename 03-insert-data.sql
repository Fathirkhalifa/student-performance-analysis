USE StudentPerformanceDB;
GO

-- 1. INSERT STUDENTS
INSERT INTO dbo.students
    (student_id, student_name, gender, major, enrollment_year)
SELECT *
FROM (VALUES
    (1, 'Azriel', 'Male', 'Civil Engineering', 2024),
    (2, 'Logan', 'Male', 'Computer Science', 2024),
    (3, 'Amir', 'Male', 'Information Systems', 2023),
    (4, 'Pierre', 'Male', 'Law', 2024)
) AS v(student_id, student_name, gender, major, enrollment_year)
WHERE NOT EXISTS (
    SELECT 1 FROM dbo.students s
    WHERE s.student_id = v.student_id
);
GO

-- 2. INSERT COURSES
INSERT INTO dbo.courses
    (course_id, course_name, credits)
SELECT *
FROM (VALUES
    (101, 'Database Systems', 3),
    (102, 'Programming Fundamentals', 4),
    (103, 'Data Analytics', 3),
    (104, 'Computer Networks', 3)
) AS v(course_id, course_name, credits)
WHERE NOT EXISTS (
    SELECT 1 FROM dbo.courses c
    WHERE c.course_id = v.course_id
);
GO

-- 3. INSERT ENROLLMENTS
INSERT INTO dbo.enrollments
    (enrollment_id, student_id, course_id, semester, academic_year)
SELECT *
FROM (VALUES
    (1, 1, 101, 1, '2024/2025'),
    (2, 2, 102, 1, '2024/2025'),
    (3, 3, 103, 1, '2024/2025'),
    (4, 4, 104, 1, '2024/2025')
) AS v(enrollment_id, student_id, course_id, semester, academic_year)
WHERE NOT EXISTS (
    SELECT 1 FROM dbo.enrollments e
    WHERE e.enrollment_id = v.enrollment_id
);
GO

-- 4. INSERT GRADES
INSERT INTO dbo.grades
    (grade_id, enrollment_id, score)
SELECT *
FROM (VALUES
    (1, 1, 85.50),
    (2, 2, 90.00),
    (3, 3, 78.50),
    (4, 4, 88.00)
) AS v(grade_id, enrollment_id, score)
WHERE NOT EXISTS (
    SELECT 1 FROM dbo.grades g
    WHERE g.grade_id = v.grade_id
);
GO

-- 5. VERIFY INSERTED DATA
SELECT * FROM dbo.students;
SELECT * FROM dbo.courses;
SELECT * FROM dbo.enrollments;
SELECT * FROM dbo.grades;
GO