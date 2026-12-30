USE StudentPerformanceDB;
GO

-- 1. STUDENTS TABLE
IF OBJECT_ID('dbo.students', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.students (
        student_id INT PRIMARY KEY,
        student_name VARCHAR(100),
        gender VARCHAR(10),
        major VARCHAR(100),
        enrollment_year INT
    );
END;
GO

-- 2. COURSES TABLE
IF OBJECT_ID('dbo.courses', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.courses (
        course_id INT PRIMARY KEY,
        course_name VARCHAR(100),
        credits INT
    );
END;
GO

-- 3. ENROLLMENTS TABLE
IF OBJECT_ID('dbo.enrollments', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.enrollments (
        enrollment_id INT PRIMARY KEY,
        student_id INT,
        course_id INT,
        semester INT,
        academic_year VARCHAR(20),

        FOREIGN KEY (student_id)
            REFERENCES dbo.students(student_id),
        FOREIGN KEY (course_id)
            REFERENCES dbo.courses(course_id)
    );
END;
GO

-- 4. GRADES TABLE
IF OBJECT_ID('dbo.grades', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.grades (
        grade_id INT PRIMARY KEY,
        enrollment_id INT,
        score DECIMAL(5,2),

        FOREIGN KEY (enrollment_id)
            REFERENCES dbo.enrollments(enrollment_id)
    );
END;
GO

-- 5. VERIFY CREATED TABLES
SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE'
    AND TABLE_SCHEMA = 'dbo'
ORDER BY TABLE_NAME;