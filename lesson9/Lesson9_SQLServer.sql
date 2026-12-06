CREATE DATABASE Lesson9Practice;
GO

USE Lesson9Practice;
GO

CREATE TABLE EmployeeExperience (
    EID INT IDENTITY(1,1) PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Experience INT NOT NULL
);

CREATE TABLE EmployeeSalary (
    EID INT PRIMARY KEY NONCLUSTERED,
    Name VARCHAR(100) NOT NULL,
    Salary DECIMAL(10,2) NOT NULL,
    Age INT NOT NULL
);

INSERT INTO EmployeeExperience (Name, Experience)
VALUES
    ('Akash', 4),
    ('Harry', 3),
    ('Pranjul', 2),
    ('Raman', 1),
    ('Isha', 2);

INSERT INTO EmployeeSalary (EID, Name, Salary, Age)
VALUES
    (1, 'Akash', 65000, 28),
    (2, 'Harry', 38000, 30),
    (3, 'Pranjul', 33500, 34),
    (4, 'Raman', 27000, 29),
    (5, 'Isha', 40000, 31);

SELECT * FROM EmployeeExperience;
SELECT * FROM EmployeeSalary;
GO