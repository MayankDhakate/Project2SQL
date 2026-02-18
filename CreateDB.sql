IF DB_ID('Project2SQL') IS NULL
BEGIN
    CREATE DATABASE Project2SQL;
END
GO

USE Project2SQL;
GO

-- Drop tables if they exist (safe rerun)
IF OBJECT_ID('Student', 'U') IS NOT NULL DROP TABLE Student;
IF OBJECT_ID('Professor', 'U') IS NOT NULL DROP TABLE Professor;
IF OBJECT_ID('Department', 'U') IS NOT NULL DROP TABLE Department;
IF OBJECT_ID('College', 'U') IS NOT NULL DROP TABLE College;
IF OBJECT_ID('University', 'U') IS NOT NULL DROP TABLE University;
GO