-- LESSON 14 | MODULE RECAP | Microsoft SQL Server / SSMS
-- Run the setup once on a fresh database. If the database already exists,
-- do not rerun setup; use a new database name or continue with exercises.
-- Exercises are comments: write your answers below each task.
USE master;
GO
CREATE DATABASE Lesson14Practice;
GO
USE Lesson14Practice;
GO
CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName NVARCHAR(50) NOT NULL UNIQUE
);
CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY CLUSTERED,
    FullName NVARCHAR(80) NOT NULL,
    DepartmentID INT NOT NULL REFERENCES Departments(DepartmentID),
    ManagerID INT NULL REFERENCES Employees(EmployeeID),
    Salary DECIMAL(10,2) NOT NULL CHECK (Salary >= 0),
    IsActive BIT NOT NULL DEFAULT 1
);
CREATE TABLE EmployeeProfiles (
    EmployeeID INT PRIMARY KEY REFERENCES Employees(EmployeeID),
    Email NVARCHAR(100) NOT NULL UNIQUE
);
CREATE TABLE Projects (
    ProjectID INT PRIMARY KEY,
    ProjectName NVARCHAR(80) NOT NULL
);
CREATE TABLE Assignments (
    EmployeeID INT REFERENCES Employees(EmployeeID),
    ProjectID INT REFERENCES Projects(ProjectID),
    Hours INT NOT NULL CHECK (Hours > 0),
    PRIMARY KEY (EmployeeID, ProjectID)
);
CREATE TABLE Accounts (
    AccountID INT PRIMARY KEY,
    Balance DECIMAL(10,2) NOT NULL CHECK (Balance >= 0)
);
CREATE TABLE AppUsers (
    UserID INT PRIMARY KEY,
    Username NVARCHAR(50) NOT NULL UNIQUE,
    IsActive BIT NOT NULL
);
CREATE TABLE Scratch (ID INT PRIMARY KEY, Note NVARCHAR(100));
CREATE TABLE RawEmployees (
    EmployeeID INT PRIMARY KEY,
    FullName NVARCHAR(80), DepartmentID INT, DepartmentName NVARCHAR(50),
    Phones NVARCHAR(100)
);
INSERT INTO Departments VALUES (1,N'IT'),(2,N'Sales'),(3,N'HR'),(4,N'Marketing');
INSERT INTO Employees VALUES
(1,N'Anna',1,NULL,2500,1),(2,N'Mihai',2,NULL,2000,1),
(3,N'Elena',3,NULL,1800,1);
INSERT INTO Employees VALUES
(4,N'Victor',1,1,1500,1),(5,N'Sofia',1,1,1200,1),
(6,N'Alex',2,2,1400,0),(7,N'Maria',2,2,1200,1),
(8,N'Ion',3,3,1000,1);
INSERT INTO EmployeeProfiles VALUES (1,N'anna@example.test'),(4,N'victor@example.test'),(5,N'sofia@example.test');
INSERT INTO Projects VALUES (1,N'Website'),(2,N'Database'),(3,N'Mobile App');
INSERT INTO Assignments VALUES (1,1,10),(4,1,20),(4,2,15),(5,2,12),(2,1,5),(7,2,8);
INSERT INTO Accounts VALUES (1,500),(2,300);
INSERT INTO AppUsers VALUES (1,N'anna',1),(2,N'alex',0),(3,N'O''Neil',1);
INSERT INTO Scratch VALUES (1,N'Test A'),(2,N'Test B');
INSERT INTO RawEmployees VALUES (1,N'Anna',1,N'IT',N'111,222'),(4,N'Victor',1,N'IT',N'333,444'),(2,N'Mihai',2,N'Sales',N'555');
GO
-- END OF SETUP. Select and execute your answers individually.
-- All sample data is fictional. Expected results assume original data.

-- A. SELECT, FILTERS AND AGGREGATES (slides 6,8,9,11,18,22,29)
-- 01. Show all employees and all columns.
-- 02. Show FullName as EmployeeName and Salary as MonthlySalary using aliases.
-- 03. Find employees with salary >= 1500.
-- 04. Find salaries BETWEEN 1200 and 1800, inclusive.
-- 05. Show only active employees using the BIT column.
-- 06. Show DISTINCT salaries.
-- 07. Calculate AVG salary, named AverageSalary.
-- 08. COUNT employees in the IT department.
-- 09. Find employees earning more than ALL employees in HR using a subquery.
-- 10. Show each department ID and its employee count using GROUP BY.

-- B. RELATIONSHIPS AND JOINS (slides 15,19-21,30-35,38,40-41)
-- 11. INNER JOIN Employees and Departments; show employee and department names.
-- 12. LEFT JOIN Departments to Employees, including empty departments.
-- 13. LEFT JOIN Employees to EmployeeProfiles, including missing profiles.
-- 14. SELF JOIN Employees to Employees to show employee and manager names,
--     including employees without managers.
-- 15. CROSS JOIN Departments and Projects. How many rows should appear?
-- 16. Join Employees, Assignments and Projects to show names and hours.
-- 17. Identify the composite key in Assignments. Why are both columns needed?
-- 18. Identify one-to-one and one-to-many relationships in this database.
-- 19. Try inserting an assignment for EmployeeID 999, ProjectID 1, Hours 5.
--     Explain why the foreign key prevents an orphaned record.
-- 20. Try inserting AccountID 3 with balance -10. Explain the constraint error.

-- C. NORMALIZATION AND DATA TYPES (slides 4-5,12-14,17,24-26,33)
-- 21. Inspect RawEmployees. Which column violates 1NF? Create a separate
--     EmployeePhones table with one phone per row and migrate the five phones.
-- 22. Explain why DepartmentName depends on DepartmentID in RawEmployees.
--     Use Employees and Departments to demonstrate a 3NF design.
-- 23. Explain why IsActive uses BIT and FullName uses NVARCHAR.
--     What is a byte? Compare DATALENGTH(N'Anna') and DATALENGTH('Anna').

-- D. CREATE, ALTER, DELETE, TRUNCATE AND INDEXES (slides 7,16,23,27,45-46)
-- 24. CREATE a table Training with TrainingID (primary key), Title (NVARCHAR),
--     and IsCompleted (BIT, default 0). Insert three rows with IDs 1,2,3.
-- 25. ALTER Training to add a nullable CompletionDate DATE column.
-- 26. DELETE only TrainingID 2. Verify two rows remain.
-- 27. TRUNCATE TABLE Training. Verify zero rows remain; table still exists.
-- 28. Inspect Employees indexes using sp_helpindex. Explain clustered indexes.
--     Create a nonclustered index on Salary (extra comparison exercise).
-- 29. Fix this syntax error: SELEC FullName FORM Employees;

-- E. VIEWS AND STORED PROCEDURES (slides 36-37,43-44,47 and lesson plan)
-- Use GO before and after each CREATE/ALTER VIEW or PROCEDURE batch.
-- 30. CREATE VIEW ActiveEmployees showing ID, name and salary for active staff.
--     Query the view.
-- 31. CREATE PROCEDURE GetAllEmployees to return all employees. EXEC it.
-- 32. CREATE PROCEDURE GetEmployeesByDepartment with @DepartmentID INT.
--     Execute it with 1; expect three employees.
-- 33. CREATE PROCEDURE GetHighestSalary with @Highest DECIMAL(10,2) OUTPUT.
--     Declare a variable, execute the procedure and display the result.
-- 34. CREATE PROCEDURE CheckEmployee with @EmployeeID INT; RETURN 0 if found,
--     otherwise RETURN 1. Capture the return code for IDs 1 and 999.
-- 35. ALTER GetAllEmployees to sort by Salary descending; execute it again.

-- F. TRANSACTIONS AND SECURITY (slide 2, slide 39)
-- 36. BEGIN TRANSACTION; transfer 100 from Account 1 to Account 2 using two
--     UPDATE statements. Inspect balances, then ROLLBACK. Verify 500 and 300.
-- 37. Repeat the transfer and COMMIT. Verify balances 400 and 400.
-- 38. CREATE PROCEDURE FindActiveUser with @Username NVARCHAR(50), using a
--     static SELECT with WHERE Username = @Username AND IsActive = 1.
--     Test anna, alex, and O'Neil (escape apostrophe in SQL string literals).
--     Explain why parameters keep input separate from SQL code.
--     This is a lookup demonstration, NOT a real password/login system.
-- 39. Create a database user WITHOUT LOGIN named PracticeReader. Grant only
--     SELECT on dbo.ActiveEmployees (created in task 30). Explain least privilege.
--     Optional: test using EXECUTE AS USER and REVERT, if authorized.
-- 40. Explain the Database Engine and model system database. Inspect model
--     using SELECT name FROM sys.databases; do not modify system databases.

-- G. BACKUP AND RESTORE (slides 10,28,42)
-- 41. Explain full versus differential backup and which backups are needed
--     to restore to the time of the latest differential backup.
-- 42. Optional teacher-supervised lab: create a full backup of Lesson14Practice,
--     then a differential backup. Use separate files in a server-writable path.
--     Restore to a NEW database name, not over the original database.
--     Backup/restore requires appropriate permissions and server file paths.
--     Do not execute against production databases.

-- END OF EXERCISES
