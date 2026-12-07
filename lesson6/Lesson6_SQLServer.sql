IF DB_ID('Lesson6Practice') IS NULL
    CREATE DATABASE Lesson6Practice;

GO

USE Lesson6Practice;

GO

-- One-to-One Relationship (1:1)

CREATE TABLE users (
    user_id INT PRIMARY KEY,
    username VARCHAR(50)
);

CREATE TABLE user_profiles (
    profile_id INT PRIMARY KEY,
    user_id INT UNIQUE,
    profile_data VARCHAR(255),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

INSERT INTO users (user_id, username)
VALUES
(1, 'ramesh'),
(2, 'riya'),
(3, 'akhil');

INSERT INTO user_profiles (profile_id, user_id, profile_data)
VALUES
(1, 1, 'xyz'),
(2, 2, 'abc'),
(3, 3, 'gfg');

SELECT * FROM users;
SELECT * FROM user_profiles;

-- Violation of One-to-One Relationship
-- user_id must be unique

-- INSERT INTO user_profiles VALUES (4, 1, 'test');


-- One-to-Many Relationship (1:M)

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50)
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    department_id INT,
    FOREIGN KEY (department_id)
        REFERENCES departments(department_id)
);

INSERT INTO departments
VALUES
(1, 'Technical'),
(2, 'Accounts'),
(3, 'PR'),
(4, 'Product Management');

INSERT INTO employees
VALUES
(1, 'Ramesh', 3),
(2, 'Riya', 1),
(3, 'Neha', 2),
(4, 'Mayank', 1),
(5, 'Kritika', 4),
(6, 'Anuj', 4),
(7, 'Sam', 1),
(8, 'Gurpreet', 2);

SELECT * FROM departments;
SELECT * FROM employees;


-- Many-to-Many Relationship (M:N)

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50)
);

CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(50)
);

-- Junction Table

CREATE TABLE student_courses (
    student_id INT,
    course_id INT,
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

INSERT INTO students
VALUES
(1, 'Alice'),
(2, 'Bob'),
(3, 'Charlie');

INSERT INTO courses
VALUES
(101, 'Mathematics'),
(102, 'History'),
(103, 'Computer Science');

INSERT INTO student_courses
VALUES
(1, 101),
(1, 102),
(2, 102);

SELECT * FROM students;
SELECT * FROM courses;
SELECT * FROM student_courses;


-- Referential Integrity

CREATE TABLE Customer (
    CustomerID INT PRIMARY KEY,
    Name VARCHAR(100)
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    FOREIGN KEY (CustomerID)
        REFERENCES Customer(CustomerID)
);

INSERT INTO Customer
VALUES
(1, 'Alice'),
(2, 'Bob');

INSERT INTO Orders
VALUES
(101, 1),
(102, 2);

-- Violation of Referential Integrity
-- CustomerID = 3 does not exist

-- INSERT INTO Orders VALUES (103, 3);

SELECT * FROM Customer;
SELECT * FROM Orders;


-- How to create a relationship using SQL Designer

IF DB_ID('school') IS NULL
    CREATE DATABASE school;

GO

USE school;

GO

CREATE TABLE Courses (
    CourseId INT IDENTITY(1,1) PRIMARY KEY,
    Title NVARCHAR(50),
    NumberOfCredits INT,
    CourseCode NVARCHAR(50)
);

INSERT INTO Courses (Title, NumberOfCredits, CourseCode)
VALUES
('HTML', 5, 'CS100'),
('SQL', 3, 'CS101'),
('PHP', 2, 'CS102'),
('Java', 3, 'CS103'),
('.Net', 4, 'CS104');

CREATE TABLE Students (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    FirstName NVARCHAR(50),
    LastName NVARCHAR(50),
    DateJoined DATE
);

-- Create the Teacher Table

CREATE TABLE Teacher (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    FirstName NVARCHAR(50),
    LastName NVARCHAR(50),
    DateJoined DATE
);

-- Create the Enrollments Table

CREATE TABLE Enrollments (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    TeacherId INT,
    StudentId INT,
    CourseId INT
);

-- Now we actually create the relationships

ALTER TABLE Enrollments
ADD CONSTRAINT FK_Enrollments_Teachers
FOREIGN KEY (TeacherId) REFERENCES Teacher(Id);

-- Task: Do the same with the Students table and CourseID

ALTER TABLE Enrollments
ADD CONSTRAINT FK_Enrollments_Students
FOREIGN KEY (StudentId) REFERENCES Students(Id);

ALTER TABLE Enrollments
ADD CONSTRAINT FK_Enrollments_Courses
FOREIGN KEY (CourseId) REFERENCES Courses(CourseId);

INSERT INTO Students (FirstName, LastName, DateJoined)
VALUES
('Alice', 'Smith', '2026-09-01'),
('Bob', 'Johnson', '2026-09-01'),
('Charlie', 'Brown', '2026-09-01');

INSERT INTO Teacher (FirstName, LastName, DateJoined)
VALUES
('Trevor', 'Williams', '2026-09-01'),
('John', 'Smith', '2026-09-01');

INSERT INTO Enrollments (TeacherId, StudentId, CourseId)
VALUES
(1, 1, 1),
(1, 1, 2),
(2, 2, 3),
(1, 3, 2);

SELECT * FROM Courses;
SELECT * FROM Students;
SELECT * FROM Teacher;
SELECT * FROM Enrollments;

-- Database Diagram (Visual Tool)
-- Go to Database Diagrams in SSMS
-- Create a new diagram
-- Add Courses, Students, Teacher and Enrollments


-- TASK: Hospital Management Database

-- Step 1: Create Database

IF DB_ID('Hospital') IS NULL
    CREATE DATABASE Hospital;

GO

USE Hospital;

GO

-- Step 2: Departments Table

CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY IDENTITY(1,1),
    Name VARCHAR(100) NOT NULL,
    Floor INT,
    BedCount INT,
    DailyPrice DECIMAL(10,2)
);

SELECT * FROM Departments;

-- Primary Key: DepartmentID
-- Stores department details.


-- Step 3: Doctors Table

CREATE TABLE Doctors (
    DoctorID INT PRIMARY KEY IDENTITY(1,1),
    LastName VARCHAR(100) NOT NULL,
    FirstName VARCHAR(100) NOT NULL,
    Phone VARCHAR(20),
    Email VARCHAR(100),
    Experience INT,
    DepartmentID INT NOT NULL,
    FOREIGN KEY (DepartmentID)
        REFERENCES Departments(DepartmentID)
);

SELECT * FROM Doctors;

-- Primary Key: DoctorID
-- Foreign Key: DepartmentID
-- Relationship: One Department -> Many Doctors


-- Step 4: Patients Table

CREATE TABLE Patients (
    PatientID INT PRIMARY KEY IDENTITY(1,1),
    LastName VARCHAR(100) NOT NULL,
    FirstName VARCHAR(100) NOT NULL,
    BirthDate DATE,
    Phone VARCHAR(20),
    Address VARCHAR(200)
);

SELECT * FROM Patients;

-- Primary Key: PatientID
-- Stores patient details.


-- TASK: Create the Appointments Table

CREATE TABLE Appointments (
    AppointmentID INT PRIMARY KEY IDENTITY(1,1),
    DoctorID INT NOT NULL,
    PatientID INT NOT NULL,
    DepartmentID INT NOT NULL,
    AppointmentDate DATETIME,
    Diagnosis VARCHAR(100),
    FOREIGN KEY (DoctorID) REFERENCES Doctors(DoctorID),
    FOREIGN KEY (PatientID) REFERENCES Patients(PatientID),
    FOREIGN KEY (DepartmentID)
        REFERENCES Departments(DepartmentID)
);

SELECT * FROM Appointments;


-- Step 5: Hospitalizations Table

CREATE TABLE Hospitalizations (
    HospitalizationID INT PRIMARY KEY IDENTITY(1,1),
    AdmissionDate DATE NOT NULL DEFAULT (GETDATE()),
    DischargeDate DATE,
    Diagnosis VARCHAR(200),
    PatientID INT NOT NULL,
    DoctorID INT NOT NULL,
    DepartmentID INT NOT NULL,
    FOREIGN KEY (PatientID) REFERENCES Patients(PatientID),
    FOREIGN KEY (DoctorID) REFERENCES Doctors(DoctorID),
    FOREIGN KEY (DepartmentID)
        REFERENCES Departments(DepartmentID)
);

SELECT * FROM Hospitalizations;

-- Primary Key: HospitalizationID

-- Foreign Keys:
-- PatientID -> each hospitalization belongs to one patient
-- DoctorID -> each hospitalization is managed by one doctor
-- DepartmentID -> each hospitalization belongs to one department

-- Here we create three 1-to-many relationships.


-- Step 6: Medicines Table

CREATE TABLE Medicines (
    MedicineID INT PRIMARY KEY IDENTITY(1,1),
    Name VARCHAR(100),
    Manufacturer VARCHAR(100),
    Price DECIMAL(10,2)
);

SELECT * FROM Medicines;

-- Primary Key: MedicineID
-- Stores medicine details.


-- Step 7: Hospitalizations_Medicines Table (Junction Table)

CREATE TABLE Hospitalizations_Medicines (
    HospitalizationID INT,
    MedicineID INT,
    Dose VARCHAR(50),
    Quantity INT,
    PRIMARY KEY (HospitalizationID, MedicineID),
    FOREIGN KEY (HospitalizationID)
        REFERENCES Hospitalizations(HospitalizationID),
    FOREIGN KEY (MedicineID)
        REFERENCES Medicines(MedicineID)
);

SELECT * FROM Hospitalizations_Medicines;

-- Composite Primary Key:
-- (HospitalizationID, MedicineID)

-- Foreign Keys:
-- HospitalizationID -> links to one hospitalization
-- MedicineID -> links to one medicine

-- This creates the many-to-many relationship
-- between hospitalizations and medicines.


-- Final Relationships Overview

-- Departments (1) -> (M) Doctors

-- Patients (1) -> (M) Hospitalizations

-- Doctors (1) -> (M) Hospitalizations

-- Departments (1) -> (M) Hospitalizations

-- Hospitalizations (M) -> (M) Medicines
-- (through junction table)


-- INSERT SAMPLE DATA

INSERT INTO Departments (Name, Floor, BedCount, DailyPrice)
VALUES
('Cardiology', 1, 20, 150.00),
('Neurology', 2, 15, 200.00),
('General Medicine', 3, 30, 100.00);

INSERT INTO Doctors
(LastName, FirstName, Phone, Email, Experience, DepartmentID)
VALUES
('Smith', 'John', '123456789', 'john@hospital.com', 10, 1),
('Brown', 'Anna', '987654321', 'anna@hospital.com', 5, 2),
('Wilson', 'David', '555123456', 'david@hospital.com', 7, 1);

INSERT INTO Patients
(LastName, FirstName, BirthDate, Phone, Address)
VALUES
('Johnson', 'Alice', '2000-05-10', '111222333', 'Main Street'),
('Williams', 'Bob', '1995-08-15', '444555666', 'Park Street'),
('Davis', 'Charlie', '1985-03-20', '777888999', 'Green Street');

INSERT INTO Appointments
(DoctorID, PatientID, DepartmentID, AppointmentDate, Diagnosis)
VALUES
(1, 1, 1, '2026-12-07T10:00:00', 'Hypertension'),
(2, 2, 2, '2026-12-07T11:00:00', 'Migraine'),
(3, 3, 1, '2026-12-07T12:00:00', 'Chest pain');

INSERT INTO Hospitalizations
(Diagnosis, PatientID, DoctorID, DepartmentID)
VALUES
('Hypertension', 1, 1, 1),
('Migraine', 2, 2, 2),
('Chest pain', 3, 3, 1);

INSERT INTO Medicines (Name, Manufacturer, Price)
VALUES
('Paracetamol', 'Manufacturer A', 5.50),
('Ibuprofen', 'Manufacturer B', 7.00),
('Aspirin', 'Manufacturer C', 4.50);

INSERT INTO Hospitalizations_Medicines
(HospitalizationID, MedicineID, Dose, Quantity)
VALUES
(1, 1, '500mg', 10),
(1, 2, '200mg', 5),
(2, 1, '500mg', 8),
(3, 3, '100mg', 12);

SELECT * FROM Departments;
SELECT * FROM Doctors;
SELECT * FROM Patients;
SELECT * FROM Appointments;
SELECT * FROM Hospitalizations;
SELECT * FROM Medicines;
SELECT * FROM Hospitalizations_Medicines;


-- Database Diagrams

-- 1. Go to Database Diagrams

-- 2. Create a new diagram and add all tables:
-- Departments
-- Doctors
-- Patients
-- Appointments
-- Hospitalizations
-- Medicines
-- Hospitalizations_Medicines

-- 3. Look at the lines between the tables.