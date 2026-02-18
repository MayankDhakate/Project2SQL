USE Project2SQL;
GO
-- ============================================
-- 1. List of students who belong to University 'AAAAAA'
-- ============================================
SELECT s.StudentId, s.StudentName, s.StudentAddress, s.Age, s.StudentPercentage, s.StudentMarks, s.StudentResult, d.DepartmentName, c.CollegeName, u.UniversityName
FROM Student s
JOIN Department d ON s.DepartmentId = d.DepartmentId
JOIN College c ON d.CollegeId = c.CollegeId
JOIN University u ON c.UniversityId = u.UniversityId
WHERE u.UniversityName = 'AAAAAA University';
GO

-- ============================================
-- 2. Group students university-wise, college-wise, department-wise
-- ============================================
SELECT u.UniversityName, c.CollegeName, d.DepartmentName, COUNT(s.StudentId) AS TotalStudents
FROM Student s
JOIN Department d ON s.DepartmentId = d.DepartmentId
JOIN College c ON d.CollegeId = c.CollegeId
JOIN University u ON c.UniversityId = u.UniversityId
GROUP BY u.UniversityName, c.CollegeName, d.DepartmentName
ORDER BY u.UniversityName, c.CollegeName, d.DepartmentName;
GO

-- ============================================
-- 3. Professors with salary > 50,000
-- ============================================
SELECT u.UniversityName, c.CollegeName, d.DepartmentName, p.ProfessorId, p.ProfessorName, p.ProfessorAddress, p.ProfessorAge, p.Salary
FROM Professor p
JOIN Department d ON p.DepartmentId = d.DepartmentId
JOIN College c ON d.CollegeId = c.CollegeId
JOIN University u ON c.UniversityId = u.UniversityId
WHERE p.Salary > 50000
ORDER BY u.UniversityName, c.CollegeName;
GO

-- ============================================
-- 4. Sum of salary for University 'BBBBBB'
-- ============================================
SELECT u.UniversityName, SUM(p.Salary) AS TotalSalary
FROM Professor p
JOIN Department d ON p.DepartmentId = d.DepartmentId
JOIN College c ON d.CollegeId = c.CollegeId
JOIN University u ON c.UniversityId = u.UniversityId
WHERE u.UniversityName = 'BBBBBB University'
GROUP BY u.UniversityName;
GO

-- ============================================
-- 5. Count students university-wise for First, Second, Third division
-- ============================================
SELECT u.UniversityName, s.StudentResult, COUNT(*) AS TotalStudents
FROM Student s
JOIN Department d ON s.DepartmentId = d.DepartmentId
JOIN College c ON d.CollegeId = c.CollegeId
JOIN University u ON c.UniversityId = u.UniversityId
GROUP BY u.UniversityName, s.StudentResult
ORDER BY u.UniversityName, s.StudentResult;
GO

-- ============================================
-- 6. List of students in 'Computer Science' department
-- ============================================
SELECT s.StudentId, s.StudentName, s.StudentAddress, s.Age, s.StudentPercentage, s.StudentMarks, s.StudentResult, d.DepartmentName, c.CollegeName, u.UniversityName
FROM Student s
JOIN Department d ON s.DepartmentId = d.DepartmentId
JOIN College c ON d.CollegeId = c.CollegeId
JOIN University u ON c.UniversityId = u.UniversityId
WHERE d.DepartmentName = 'Computer Science';
GO

-- ============================================
-- 7. Name of the university with student having maximum marks
-- ============================================
SELECT TOP 1 u.UniversityName, s.StudentName, s.StudentMarks
FROM Student s
JOIN Department d ON s.DepartmentId = d.DepartmentId
JOIN College c ON d.CollegeId = c.CollegeId
JOIN University u ON c.UniversityId = u.UniversityId
ORDER BY s.StudentMarks DESC;
GO

-- ============================================
-- 8. List of students who study in grade 'A' University
-- ============================================
SELECT s.StudentId, s.StudentName, s.StudentAddress, s.Age, s.StudentPercentage, s.StudentMarks, s.StudentResult, d.DepartmentName, c.CollegeName, u.UniversityName, u.UniversityGrade
FROM Student s
JOIN Department d ON s.DepartmentId = d.DepartmentId
JOIN College c ON d.CollegeId = c.CollegeId
JOIN University u ON c.UniversityId = u.UniversityId
WHERE u.UniversityGrade = 'A';
GO

-- ============================================
-- 9. Percentage of passed students in University 'AAAAAA'
-- ============================================
SELECT u.UniversityName,
       (COUNT(CASE WHEN s.StudentResult IN ('First','Second','Third') THEN 1 END) * 100.0 / COUNT(*)) AS PassPercentage
FROM Student s
JOIN Department d ON s.DepartmentId = d.DepartmentId
JOIN College c ON d.CollegeId = c.CollegeId
JOIN University u ON c.UniversityId = u.UniversityId
WHERE u.UniversityName = 'AAAAAA University'
GROUP BY u.UniversityName;
GO

-- ============================================
-- 10. Percentage of passed students college-wise
-- ============================================
SELECT c.CollegeName,
       (COUNT(CASE WHEN s.StudentResult IN ('First','Second','Third') THEN 1 END) * 100.0 / COUNT(*)) AS PassPercentage
FROM Student s
JOIN Department d ON s.DepartmentId = d.DepartmentId
JOIN College c ON d.CollegeId = c.CollegeId
GROUP BY c.CollegeName
ORDER BY c.CollegeName;
GO