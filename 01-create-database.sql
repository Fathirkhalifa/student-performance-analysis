-- =========================================
-- PROJECT: STUDENT PERFORMANCE ANALYSIS
-- DATABASE: StudentPerformanceDB
-- DBMS: Microsoft SQL Server
-- =========================================

USE master;
GO

IF DB_ID('StudentPerformanceDB') IS NULL
BEGIN
    CREATE DATABASE StudentPerformanceDB;
END;
GO

USE StudentPerformanceDB;
GO