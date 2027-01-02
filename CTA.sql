-- Create LMS database
CREATE DATABASE IF NOT EXISTS LMS_Day3;
-- drop DATABASE LMS_Day3;

-- Select LMS database
USE LMS_Day3;

-- Set recursive CTE iteration limit
SET SESSION max_recursive_iterations = 1000;

-- Create Institutions table
CREATE TABLE IF NOT EXISTS Institutions (
    InstitutionID INT PRIMARY KEY AUTO_INCREMENT,
    InstitutionName VARCHAR(150) NOT NULL,
    CampusName VARCHAR(100),
    City VARCHAR(100)
);

-- Insert institution records
INSERT IGNORE INTO Institutions (InstitutionID, InstitutionName, CampusName, City)
VALUES
(1, 'Next Planners Institute of Technology',
 'Alamdar Chowk', 'Skardu'),
(2, 'Next Planners Institute of Technology', 'Abdullah Hospital Campus', 'Skardu');

-- Display Institutions table
SELECT * FROM Institutions;

-- Create Departments table
CREATE TABLE IF NOT EXISTS Departments (
    DepartmentID INT PRIMARY KEY AUTO_INCREMENT,
    InstitutionID INT NOT NULL,
    DepartmentName VARCHAR(150) NOT NULL,
    ParentDepartmentID INT NULL,
    FOREIGN KEY (InstitutionID) REFERENCES Institutions(InstitutionID),
    FOREIGN KEY (ParentDepartmentID) REFERENCES Departments(DepartmentID)
);

-- Insert department records
INSERT IGNORE INTO Departments (DepartmentID, InstitutionID, DepartmentName, ParentDepartmentID)
VALUES
(1, 1, 'Academic Department', NULL),
(2, 1, 'Matric Tech', 1),
(3, 1, 'Intermediate Tech', 1),
(4, 1, 'BS Programs', 1),
(5, 1, 'Short Courses', 1),
(6, 1, 'Computer Science', 4),
(7, 1, 'Information Technology', 3),
(8, 1, 'Software Engineering', 6),
(9, 1, 'Web Development', 5),
(10, 1, 'Mobile App Development', 5),
(11, 1, 'Database Development', 5);

-- Display Departments table
SELECT * FROM Departments;

-- Create Users table
CREATE TABLE IF NOT EXISTS Users (
    UserID INT PRIMARY KEY AUTO_INCREMENT,
    FullName VARCHAR(150) NOT NULL,
    Email VARCHAR(150) UNIQUE,
    UserRole VARCHAR(50) NOT NULL,
    InstitutionID INT NOT NULL,
    DepartmentID INT NULL, 
    FOREIGN KEY (InstitutionID) REFERENCES Institutions(InstitutionID),
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

-- Insert user records
INSERT IGNORE INTO Users (UserID, FullName, Email, UserRole, InstitutionID, DepartmentID)
VALUES
(1, 'Muhammad Ali Anjum', 'superadmin@npit.edu.pk', 'SUPER_ADMIN', 1, 1),
(2, 'Ghulam Rasool', 'admin@npit.edu.pk', 'ADMIN', 1, 1),
(3, 'Muhammad Ibrahim', 'finance@npit.edu.pk', 'FINANCE_OFFICER', 1, 1),
(4, 'Sharafat Ali', 'hod@npit.edu.pk', 'HOD', 1, 6),
(5, 'Sir Anjum', 'teacher@npit.edu.pk', 'TEACHER', 1, 6),
(6, 'Ali Ahmed', 'ali@student.com', 'STUDENT', 1, 6),
(7, 'Sara Hussain', 'sara@s tudent.com', 'STUDENT', 1, 6),
(8, 'Ahmed Hussain', 'course@npit.edu.pk', 'COURSE_COORDINATOR', 1, 5),
(9, 'Murtaza Hussain', 'exam@npit.edu.pk', 'EXAMS_COORDINATOR', 1, 1),
(10, 'Usman Ali', 'webteacher@npit.edu.pk', 'TEACHER', 1, 9);

-- Display Users table
SELECT * FROM Users;

-- Create HR Employees table
CREATE TABLE IF NOT EXISTS HR_Employees (
    EmployeeID INT PRIMARY KEY AUTO_INCREMENT,
    EmployeeName VARCHAR(150) NOT NULL,
    Designation VARCHAR(100),
    Email VARCHAR(150) UNIQUE,
    Phone VARCHAR(30),
    DepartmentID INT,
    JoiningDate DATE,
    EmploymentStatus VARCHAR(50),
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

-- Insert HR employee records
INSERT IGNORE INTO HR_Employees (EmployeeID, EmployeeName, Designation, Email, Phone, DepartmentID, JoiningDate, EmploymentStatus)
VALUES
(1, 'Muhammad Ibrahim', 'HR Manager', 'ibrahim@npit.edu.pk', '03001234567', 1, '2024-01-10', 'Active'),
(2, 'Ali Hussain', 'HR Officer', 'ali.hussain@npit.edu.pk', '03001234568', 1, '2024-03-15', 'Active'),
(3, 'Sir Anjum', 'Computer Science Teacher', 'anjum.hr@npit.edu.pk', '03001234569', 6, '2025-08-01', 'Active'),
(4, 'Ahmed Ali', 'Web Development Instructor', 'ahmed.hr@npit.edu.pk', '03001234570', 9, '2025-09-01', 'Active');

-- Display HR Employees table
SELECT * FROM HR_Employees;

-- Create Programs table
CREATE TABLE IF NOT EXISTS Programs (
    ProgramID INT PRIMARY KEY AUTO_INCREMENT,
    ProgramName VARCHAR(150) NOT NULL,
    ProgramLevel VARCHAR(100),
    Duration VARCHAR(50),
    DepartmentID INT,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

-- Insert program records
INSERT IGNORE INTO Programs (ProgramID, ProgramName, ProgramLevel, Duration, DepartmentID)
VALUES
(1, 'Matric Tech', 'Matric', '2 Years', 2),
(2, 'ICS', 'Intermediate', '2 Years', 3),
(3, 'IoT and Data Coding', 'Intermediate', '2 Years', 3),
(4, 'Graphic and Media Production', 'Intermediate', '2 Years', 3),
(5, 'Tourism and Hospitality', 'Intermediate', '2 Years', 3),
(6, 'BS Computer Science', 'BS', '4 Years', 6),
(7, 'MS Office', 'Short Course', '3 Months', 5),
(8, 'Web Development', 'Short Course', '3 Months', 5),
(9, 'WordPress', 'Short Course', '3 Months', 5),
(10, 'Python Programming', 'Short Course', '3 Months', 5),
(11, 'Digital Marketing', 'Short Course', '3 Months', 5),
(12, 'Graphic Designing', 'Short Course', '3 Months', 5);

-- Display Programs table
SELECT * FROM Programs;

-- Create Sections table
CREATE TABLE IF NOT EXISTS Sections (
    SectionID INT PRIMARY KEY AUTO_INCREMENT,
    SectionName VARCHAR(100) NOT NULL,
    ProgramID INT NOT NULL,
    DepartmentID INT NOT NULL,
    ClassTeacherID INT NULL,
    AcademicYear VARCHAR(20),
    Capacity INT,
    SectionStatus VARCHAR(50),
    FOREIGN KEY (ProgramID) REFERENCES Programs(ProgramID),
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID),
    FOREIGN KEY (ClassTeacherID) REFERENCES Users(UserID)
);

-- Insert section records
INSERT IGNORE INTO Sections (SectionID, SectionName, ProgramID, DepartmentID, ClassTeacherID, AcademicYear, Capacity, SectionStatus)
VALUES
(1, 'BSCS Section A', 6, 6, 5, '2026-2027', 40, 'Active'),
(2, 'BSCS Section B', 6, 6, 5, '2026-2027', 40, 'Active'),
(3, 'ICS Section A', 2, 3, 5, '2026-2027', 35, 'Active'),
(4, 'Web Development Batch A', 8, 9, 10, '2026-2027', 25, 'Active'),
(5, 'Web Development Batch B', 8, 9, 10, '2026-2027', 25, 'Active'),
(6, 'MS Office Batch A', 7, 5, 10, '2026-2027', 30, 'Active');

-- Display Sections table
SELECT * FROM Sections;

-- Create Courses table
CREATE TABLE IF NOT EXISTS Courses (
    CourseID INT PRIMARY KEY AUTO_INCREMENT,
    CourseName VARCHAR(150) NOT NULL,
    ProgramID INT NOT NULL,
    TeacherID INT NOT NULL,
    CreditHours INT,
    FOREIGN KEY (ProgramID) REFERENCES Programs(ProgramID),
    FOREIGN KEY (TeacherID) REFERENCES Users(UserID)
);

-- Insert course records
INSERT IGNORE INTO Courses (CourseID, CourseName, ProgramID, TeacherID, CreditHours)
VALUES
(1, 'Database Development', 6, 5, 3),
(2, 'Frontend Development', 6, 5, 3),
(3, 'Mobile App Development', 6, 5, 4),
(4, 'MS Office Fundamentals', 7, 10, 2),
(5, 'Python Programming', 10, 5, 3),
(6, 'Computer Fundamentals', 2, 5, 3),
(7, 'Web Development Basics', 8, 10, 4);

-- Display Courses table
SELECT * FROM Courses;

-- Create Student Enrollments table
CREATE TABLE IF NOT EXISTS StudentEnrollments (
    EnrollmentID INT PRIMARY KEY AUTO_INCREMENT,
    StudentID INT NOT NULL,
    SectionID INT NOT NULL,
    EnrollmentDate DATE,
    EnrollmentStatus VARCHAR(50),
    FOREIGN KEY (StudentID) REFERENCES Users(UserID),
    FOREIGN KEY (SectionID) REFERENCES Sections(SectionID)
);

-- Insert student enrollment records
INSERT IGNORE INTO StudentEnrollments (EnrollmentID, StudentID, SectionID, EnrollmentDate, EnrollmentStatus)
VALUES
(1, 6, 1, '2026-09-01', 'Enrolled'),
(2, 7, 1, '2026-09-02', 'Enrolled'),
(3, 6, 2, '2026-09-05', 'Completed');

-- Display Student Enrollments table
SELECT * FROM StudentEnrollments;

-- Display students using CTE
WITH StudentList AS (
    SELECT UserID, FullName, Email
    FROM Users
    WHERE UserRole = 'STUDENT'
)
SELECT * FROM StudentList;

-- Display teachers using CTE
WITH TeacherList AS (
    SELECT UserID, FullName, Email
    FROM Users
    WHERE UserRole = 'TEACHER'
)
SELECT * FROM TeacherList;

-- Display HR employees using CTE
WITH EmployeeList AS (
    SELECT EmployeeID, EmployeeName, Designation
    FROM HR_Employees
)
SELECT * FROM EmployeeList;

-- Count users by role using CTE
WITH RoleCounts AS (
    SELECT UserRole, COUNT(*) AS TotalUsers
    FROM Users
    GROUP BY UserRole
)
SELECT * FROM RoleCounts;

-- Count students, teachers and HR employees using multiple CTEs
WITH
StudentCount AS (
    SELECT COUNT(*) AS TotalStudents
    FROM Users
    WHERE UserRole = 'STUDENT'
),
TeacherCount AS (
    SELECT COUNT(*) AS TotalTeachers
    FROM Users
    WHERE UserRole = 'TEACHER'
),
EmployeeCount AS (
    SELECT COUNT(*) AS TotalEmployees
    FROM HR_Employees
)
SELECT
    StudentCount.TotalStudents,
    TeacherCount.TotalTeachers,
    EmployeeCount.TotalEmployees
FROM StudentCount
CROSS JOIN TeacherCount
CROSS JOIN EmployeeCount;

-- Display complete department hierarchy using recursive CTE
WITH RECURSIVE DepartmentHierarchy AS (
    SELECT
        DepartmentID,
        DepartmentName,
        ParentDepartmentID,
        0 AS Level
    FROM Departments
    WHERE ParentDepartmentID IS NULL

    UNION ALL

    SELECT
        d.DepartmentID,
        d.DepartmentName,
        d.ParentDepartmentID,
        dh.Level + 1
    FROM Departments d
    INNER JOIN DepartmentHierarchy dh
        ON d.ParentDepartmentID = dh.DepartmentID
)
SELECT
    DepartmentID,
    CONCAT(REPEAT('    ', Level), DepartmentName) AS DepartmentHierarchy,
    ParentDepartmentID,
    Level
FROM DepartmentHierarchy
ORDER BY DepartmentID;

-- Display Computer Science department hierarchy
WITH RECURSIVE ComputerScienceHierarchy AS (
    SELECT
        DepartmentID,
        DepartmentName,
        ParentDepartmentID,
        0 AS Level
    FROM Departments
    WHERE DepartmentID = 6

    UNION ALL

    SELECT
        d.DepartmentID,
        d.DepartmentName,
        d.ParentDepartmentID,
        csh.Level + 1
    FROM Departments d
    INNER JOIN ComputerScienceHierarchy csh
        ON d.ParentDepartmentID = csh.DepartmentID
)
SELECT * FROM ComputerScienceHierarchy;

-- Display HR employees with department names
SELECT
    h.EmployeeID,
    h.EmployeeName,
    h.Designation,
    d.DepartmentName,
    h.JoiningDate,
    h.EmploymentStatus
FROM HR_Employees h
LEFT JOIN Departments d
    ON h.DepartmentID = d.DepartmentID;

-- Display sections with programs, departments and teachers
SELECT
    s.SectionID,
    s.SectionName,
    p.ProgramName,
    d.DepartmentName,
    u.FullName AS ClassTeacher,
    s.AcademicYear,
    s.Capacity
FROM Sections s
INNER JOIN Programs p
    ON s.ProgramID = p.ProgramID
INNER JOIN Departments d
    ON s.DepartmentID = d.DepartmentID
LEFT JOIN Users u
    ON s.ClassTeacherID = u.UserID;

-- Display courses with teachers and programs
SELECT
    c.CourseID,
    c.CourseName,
    p.ProgramName,
    u.FullName AS TeacherName,
    c.CreditHours
FROM Courses c
INNER JOIN Programs p
    ON c.ProgramID = p.ProgramID
INNER JOIN Users u
    ON c.TeacherID = u.UserID;

-- Display students with their enrolled sections
SELECT
    u.UserID,
    u.FullName AS StudentName,
    s.SectionName,
    p.ProgramName,
    e.EnrollmentDate,
    e.EnrollmentStatus
FROM StudentEnrollments e
INNER JOIN Users u
    ON e.StudentID = u.UserID
INNER JOIN Sections s
    ON e.SectionID = s.SectionID
INNER JOIN Programs p
    ON s.ProgramID = p.ProgramID;

-- Display LMS users with institutions and departments
SELECT
    u.UserID,
    u.FullName,
    u.UserRole,
    i.InstitutionName,
    d.DepartmentName
FROM Users u
INNER JOIN Institutions i
    ON u.InstitutionID = i.InstitutionID
LEFT JOIN Departments d
    ON u.DepartmentID = d.DepartmentID;

-- Display institution and department report
ALTER TABLE Departments
ADD COLUMN InstitutionID INT NULL;
-- Update all departments with Institution ID 1
UPDATE Departments
SET InstitutionID = 1
WHERE DepartmentID > 0;
SELECT
    i.InstitutionName,
    i.CampusName,
    d.DepartmentName
FROM Institutions i
INNER JOIN Departments d
    ON i.InstitutionID = d.InstitutionID;

-- Display department-wise HR employee count
SELECT
    d.DepartmentName,
    COUNT(h.EmployeeID) AS TotalEmployees
FROM Departments d
LEFT JOIN HR_Employees h
    ON d.DepartmentID = h.DepartmentID
GROUP BY d.DepartmentID, d.DepartmentName;

-- Display program-wise section count
SELECT
    p.ProgramName,
    COUNT(s.SectionID) AS TotalSections
FROM Programs p
LEFT JOIN Sections s
    ON p.ProgramID = s.ProgramID
GROUP BY p.ProgramID, p.ProgramName;

-- Display student count in each section
SELECT
    s.SectionName,
    p.ProgramName,
    COUNT(e.EnrollmentID) AS TotalEnrollments
FROM Sections s
INNER JOIN Programs p
    ON s.ProgramID = p.ProgramID
LEFT JOIN StudentEnrollments e
    ON s.SectionID = e.SectionID
GROUP BY s.SectionID, s.SectionName, p.ProgramName;

-- Display complete LMS overview
SELECT
    (SELECT COUNT(*) FROM Institutions) AS TotalInstitutions,
    (SELECT COUNT(*) FROM Departments) AS TotalDepartments,
    (SELECT COUNT(*) FROM Users WHERE UserRole = 'STUDENT') AS TotalStudents,
    (SELECT COUNT(*) FROM Users WHERE UserRole = 'TEACHER') AS TotalTeachers,
    (SELECT COUNT(*) FROM HR_Employees) AS TotalEmployees,
    (SELECT COUNT(*) FROM Programs) AS TotalPrograms,
    (SELECT COUNT(*) FROM Sections) AS TotalSections,
    (SELECT COUNT(*) FROM Courses) AS TotalCourses;

-- Create student information view
CREATE OR REPLACE VIEW vw_Students AS
SELECT UserID, FullName, Email, InstitutionID, DepartmentID
FROM Users
WHERE UserRole = 'STUDENT';

-- Display student view
SELECT * FROM vw_Students;

-- Create teacher information view
CREATE OR REPLACE VIEW vw_Teachers AS
SELECT UserID, FullName, Email, DepartmentID
FROM Users
WHERE UserRole = 'TEACHER';

-- Display teacher view
SELECT * FROM vw_Teachers;

-- Create HR employee information view
CREATE OR REPLACE VIEW vw_HREmployees AS
SELECT
    h.EmployeeID,
    h.EmployeeName,
    h.Designation,
    h.Email,
    d.DepartmentName,
    h.JoiningDate,
    h.EmploymentStatus
FROM HR_Employees h
LEFT JOIN Departments d
    ON h.DepartmentID = d.DepartmentID;

-- Display HR employee view
SELECT * FROM vw_HREmployees;

-- Create section details view
CREATE OR REPLACE VIEW vw_Sections AS
SELECT
    s.SectionID,
    s.SectionName,
    p.ProgramName,
    d.DepartmentName,
    u.FullName AS ClassTeacher,
    s.AcademicYear,
    s.Capacity,
    s.SectionStatus
FROM Sections s
INNER JOIN Programs p
    ON s.ProgramID = p.ProgramID
INNER JOIN Departments d
    ON s.DepartmentID = d.DepartmentID
LEFT JOIN Users u
    ON s.ClassTeacherID = u.UserID;

-- Display section view
SELECT * FROM vw_Sections;

-- Create course details view
CREATE OR REPLACE VIEW vw_CourseDetails AS
SELECT
    c.CourseID,
    c.CourseName,
    p.ProgramName,
    u.FullName AS TeacherName,
    c.CreditHours
FROM Courses c
INNER JOIN Programs p
    ON c.ProgramID = p.ProgramID
INNER JOIN Users u
    ON c.TeacherID = u.UserID;

-- Display course view
SELECT * FROM vw_CourseDetails;

-- Create student enrollment details view
CREATE OR REPLACE VIEW vw_StudentEnrollments AS
SELECT
    e.EnrollmentID,
    u.FullName AS StudentName,
    s.SectionName,
    p.ProgramName,
    e.EnrollmentDate,
    e.EnrollmentStatus
FROM StudentEnrollments e
INNER JOIN Users u
    ON e.StudentID = u.UserID
INNER JOIN Sections s
    ON e.SectionID = s.SectionID
INNER JOIN Programs p
    ON s.ProgramID = p.ProgramID;

-- Display student enrollment view
SELECT * FROM vw_StudentEnrollments;

-- Display total users by role
SELECT UserRole, COUNT(*) AS TotalUsers
FROM Users
GROUP BY UserRole;

-- Display total programs by level
SELECT ProgramLevel, COUNT(*) AS TotalPrograms
FROM Programs
GROUP BY ProgramLevel;

-- Display total employees by department
SELECT
    d.DepartmentName,
    COUNT(h.EmployeeID) AS TotalEmployees
FROM Departments d
LEFT JOIN HR_Employees h
    ON d.DepartmentID = h.DepartmentID
GROUP BY d.DepartmentID, d.DepartmentName;

-- Display total students in each program
SELECT
    p.ProgramName,
    COUNT(DISTINCT e.StudentID) AS TotalStudents
FROM Programs p
LEFT JOIN Sections s
    ON p.ProgramID = s.ProgramID
LEFT JOIN StudentEnrollments e
    ON s.SectionID = e.SectionID
GROUP BY p.ProgramID, p.ProgramName;

-- Display active and inactive employees
SELECT EmploymentStatus, COUNT(*) AS TotalEmployees
FROM HR_Employees
GROUP BY EmploymentStatus;

-- Display all tables and views
SHOW FULL TABLES;

-- Display all institution records
SELECT * FROM Institutions;

-- Display all department records
SELECT * FROM Departments;

-- Display all user records
SELECT * FROM Users;

-- Display all HR employee records
SELECT * FROM HR_Employees;

-- Display all program records
SELECT * FROM Programs;

-- Display all section records
SELECT * FROM Sections;

-- Display all course records
SELECT * FROM Courses;

-- Display all student enrollment records
SELECT * FROM StudentEnrollments;