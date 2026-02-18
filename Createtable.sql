-- Create University table
CREATE TABLE University (
    UniversityId INT PRIMARY KEY,
    UniversityName VARCHAR(100) NOT NULL,
    UniversityType VARCHAR(50),
    UniversityGrade CHAR(1),
    UniversityAddress VARCHAR(200)
);

-- Create College table
CREATE TABLE College (
    CollegeId INT PRIMARY KEY,
    CollegeName VARCHAR(100),
    CollegeType VARCHAR(50),
    CollegeAddress VARCHAR(200),
    UniversityId INT,
    FOREIGN KEY (UniversityId) REFERENCES University(UniversityId)
);

-- Create Department table
CREATE TABLE Department (
    DepartmentId INT PRIMARY KEY,
    DepartmentName VARCHAR(100),
    NumberOfClass INT,
    DepartmentHead VARCHAR(100),
    CollegeId INT,
    FOREIGN KEY (CollegeId) REFERENCES College(CollegeId)
);

-- Create Professor table
CREATE TABLE Professor (
    ProfessorId INT PRIMARY KEY,
    ProfessorName VARCHAR(100),
    ProfessorAddress VARCHAR(200),
    ProfessorAge INT,
    Salary DECIMAL(10,2),
    DepartmentId INT,
    FOREIGN KEY (DepartmentId) REFERENCES Department(DepartmentId)
);

-- Create Student table
CREATE TABLE Student (
    StudentId INT PRIMARY KEY,
    StudentName VARCHAR(100),
    StudentAddress VARCHAR(200),
    Age INT,
    StudentPercentage DECIMAL(5,2),
    StudentMarks INT,
    StudentResult VARCHAR(20),
    DepartmentId INT,
    FOREIGN KEY (DepartmentId) REFERENCES Department(DepartmentId)
);
GO