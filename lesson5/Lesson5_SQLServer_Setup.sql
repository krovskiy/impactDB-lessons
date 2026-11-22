-- STEP 1: CREATE DATABASE IF NECESSARY
IF DB_ID(N'Lesson5Practice') IS NULL
BEGIN
    CREATE DATABASE [Lesson5Practice];
END;
GO

USE [Lesson5Practice];
GO

-- STEP 2: RESET JUST THESE PRACTICE TABLES (in foreign-key-safe order)
IF OBJECT_ID(N'dbo.Enrollments', N'U') IS NOT NULL DROP TABLE dbo.Enrollments;
IF OBJECT_ID(N'dbo.Orders',      N'U') IS NOT NULL DROP TABLE dbo.Orders;
IF OBJECT_ID(N'dbo.Courses',     N'U') IS NOT NULL DROP TABLE dbo.Courses;
IF OBJECT_ID(N'dbo.Students',    N'U') IS NOT NULL DROP TABLE dbo.Students;
IF OBJECT_ID(N'dbo.Movie',       N'U') IS NOT NULL DROP TABLE dbo.Movie;
IF OBJECT_ID(N'dbo.Customers',   N'U') IS NOT NULL DROP TABLE dbo.Customers;
IF OBJECT_ID(N'dbo.Product',     N'U') IS NOT NULL DROP TABLE dbo.Product;
IF OBJECT_ID(N'dbo.CarRentalss', N'U') IS NOT NULL DROP TABLE dbo.CarRentalss;
IF OBJECT_ID(N'dbo.Locations',   N'U') IS NOT NULL DROP TABLE dbo.Locations;
GO

-- STEP 3: LOCATIONS: EXACT DATA DISPLAYED IN THE LESSON 5 SLIDE
CREATE TABLE dbo.Locations
(
    OfficeLocation VARCHAR(100) NOT NULL PRIMARY KEY,
    CityManager    VARCHAR(100) NOT NULL,
    OpenDate       DATE NOT NULL,
    PhoneNumber    VARCHAR(20) NOT NULL
);

INSERT INTO dbo.Locations
    (OfficeLocation, CityManager, OpenDate, PhoneNumber)
VALUES
    ('Houston',   'James Ford',    '2018-03-01', '713-555-0111'),
    ('New York',  'Sandra Lee',    '2019-05-22', '212-555-0123'),
    ('Boston',    'Derek Smith',   '2020-07-10', '617-555-0145'),
    ('Denver',    'Anna White',    '2021-08-15', '303-555-0167'),
    ('Miami',     'Michael Chen',  '2017-09-30', '305-555-0175'),
    ('San Diego', 'Linda Park',    '2023-01-05', '619-555-0188'),
    ('Chicago',   'Natalie Brown', '2016-02-18', '312-555-0199');
GO

-- STEP 4: CARRENTALSS: EXTENDED PRACTICE DATA FOR LESSON 5
-- OfficeLocation intentionally has NO FOREIGN KEY, so the FULL JOIN example
-- can show a rental at an office absent from the Locations table.
CREATE TABLE dbo.CarRentalss
(
    RentalID       INT NOT NULL PRIMARY KEY,
    CustomerName   NVARCHAR(100) NOT NULL,
    CarBrand       NVARCHAR(60) NOT NULL,
    CarModel       NVARCHAR(80) NOT NULL,
    CarType        NVARCHAR(30) NOT NULL,
    Transmission   NVARCHAR(20) NOT NULL,
    FuelType       CHAR(1) NOT NULL,      -- G=Gasoline, D=Diesel, E=Electric, H=Hybrid
    DailyRate      DECIMAL(10,2) NOT NULL,
    RentalDate     DATE NOT NULL,
    ReturnDate     DATE NULL,
    RentalDays     INT NOT NULL,
    TotalCost      DECIMAL(10,2) NULL,
    OfficeLocation VARCHAR(100) NOT NULL,
    RentalStatus   VARCHAR(20) NOT NULL,
    CONSTRAINT CK_L5_RentalDays CHECK (RentalDays >= 1),
    CONSTRAINT CK_L5_DailyRate CHECK (DailyRate >= 0)
);

-- Relative dates keep the exercises involving GETDATE() useful in the future.
-- Completed: ReturnDate is set; Active/Reserved/Cancelled: ReturnDate is NULL.
DECLARE @Today DATE = CONVERT(DATE, GETDATE());

INSERT INTO dbo.CarRentalss
    (RentalID, CustomerName, CarBrand, CarModel, CarType, Transmission,
     FuelType, DailyRate, RentalDate, ReturnDate, RentalDays, TotalCost,
     OfficeLocation, RentalStatus)
VALUES
    (1,  N'Emma Lee',      N'Toyota',     N'Corolla',     N'Sedan',     N'Automatic', 'G', 45.00,
         DATEADD(DAY,-30,@Today), DATEADD(DAY,-27,@Today),  3, 135.00, 'Houston',  'Completed'),
    (2,  N'Noah Patel',    N'BMW',        N'X3',          N'SUV',       N'Automatic', 'D', 125.00,
         DATEADD(DAY,-25,@Today), DATEADD(DAY,-17,@Today),  8, 1000.00,'New York', 'Completed'),
    (3,  N'Olivia Clark',  N'Honda',      N'Civic',       N'Sedan',     N'Manual',    'G', 55.00,
         DATEADD(DAY,-23,@Today), DATEADD(DAY,-21,@Today),  2, 110.00, 'Boston',   'Completed'),
    (4,  N'Emma Lee',      N'Volkswagen',N'Golf',        N'Hatchback', N'Manual',    'D', 50.00,
         DATEADD(DAY,-21,@Today), DATEADD(DAY,-16,@Today),  5, 250.00, 'Chicago',  'Completed'),
    (5,  N'Mia Garcia',    N'Tesla',      N'Model 3',     N'Sedan',     N'Automatic', 'E', 110.00,
         DATEADD(DAY,-20,@Today), DATEADD(DAY,-10,@Today), 10, 1100.00,'Miami',    'Completed'),
    (6,  N'Liam Brown',    N'Ford',       N'Focus',       N'Hatchback', N'Manual',    'G', 47.50,
         DATEADD(DAY,-19,@Today), DATEADD(DAY,-18,@Today),  1, 47.50,  'Denver',   'Completed'),
    (7,  N'Sandra Lee',    N'Volvo',      N'XC60',        N'SUV',       N'Automatic', 'H', 95.00,
         DATEADD(DAY,-16,@Today), DATEADD(DAY,-9,@Today),   7, 665.00, 'New York', 'Completed'),
    (8,  N'Anna White',    N'Toyota',     N'Prius',       N'Hatchback', N'Automatic', 'H', 67.00,
         DATEADD(DAY,-15,@Today), DATEADD(DAY,-11,@Today),  4, 268.00, 'Houston',  'Completed'),
    (9,  N'Sophia Wilson', N'Audi',       N'A4',          N'Sedan',     N'Automatic', 'G', 105.00,
         DATEADD(DAY,-14,@Today), DATEADD(DAY,-2,@Today),  12, 1260.00,'Boston',   'Completed'),
    (10, N'Ethan White',   N'Hyundai',    N'Tucson',      N'SUV',       N'Automatic', 'G', 82.00,
         DATEADD(DAY,-12,@Today), DATEADD(DAY,-9,@Today),   3, 246.00, 'Chicago',  'Completed'),
    (11, N'Mia Garcia',    N'Ford',       N'Fiesta',      N'Economy',   N'Manual',    'G', 38.00,
         DATEADD(DAY,-10,@Today), NULL,                     2, 0.00,   'Miami',    'Cancelled'),
    (12, N'James Ford',    N'BMW',        N'5 Series',    N'Sedan',     N'Automatic', 'D', 145.00,
         DATEADD(DAY,-7,@Today),  NULL,                     5, 0.00,   'Denver',   'Cancelled'),
    (13, N'Emma Lee',      N'Kia',        N'Sportage',    N'SUV',       N'Automatic', 'H', 74.00,
         DATEADD(DAY,-2,@Today),  NULL,                     6, 444.00, 'Houston',  'Active'),
    (14, N'Noah Patel',    N'Mercedes',   N'C-Class',     N'Sedan',     N'Automatic', 'G', 135.00,
         DATEADD(DAY,-1,@Today),  NULL,                     4, 540.00, 'New York', 'Active'),
    (15, N'Ava Scott',     N'Nissan',     N'Qashqai',     N'SUV',       N'Manual',    'D', 79.00,
         @Today,                NULL,                     3, 237.00, 'Seattle',  'Active'),
    (16, N'Daniel Miller', N'Volkswagen',N'Polo',        N'Economy',   N'Manual',    'G', 42.00,
         DATEADD(DAY,2,@Today),   NULL,                     7, 294.00, 'Boston',   'Reserved'),
    (17, N'Olivia Clark',  N'Volvo',      N'EX30',        N'SUV',       N'Automatic', 'E', 120.00,
         DATEADD(DAY,4,@Today),   NULL,                     9, 1080.00,'Miami',    'Reserved'),
    (18, N'Sophia Wilson', N'Toyota',     N'Yaris',       N'Economy',   N'Automatic', 'H', 48.00,
         DATEADD(DAY,3,@Today),   NULL,                     2, 96.00,  'Chicago',  'Pending');
GO

-- STEP 5: PRODUCT -- NAME + PRICE USED IN THE MULTIPLE CHOICE EXERCISE
-- Names/quantities come from the previous lesson; prices are illustrative.
CREATE TABLE dbo.Product
(
    ID       INT NOT NULL PRIMARY KEY,
    Name     NVARCHAR(60) NOT NULL,
    Quantity INT NULL,
    Price    DECIMAL(10,2) NOT NULL
);

INSERT INTO dbo.Product (ID, Name, Quantity, Price) VALUES (1234, N'Apples',  33,   1.29);
INSERT INTO dbo.Product (ID, Name, Quantity, Price) VALUES (2615, N'Oranges', 0,    1.79);
INSERT INTO dbo.Product (ID, Name, Quantity, Price) VALUES (3781, N'Pears',   29,   2.39);
INSERT INTO dbo.Product (ID, Name, Quantity, Price) VALUES (4589, N'Plums',   NULL, 2.99);
GO

-- STEP 6: CUSTOMERS -- EXACT FIVE ROWS SHOWN IN LESSON 5
CREATE TABLE dbo.Customers
(
    ID          INT NOT NULL PRIMARY KEY,
    FirstName   NVARCHAR(40) NOT NULL,
    Lastname    NVARCHAR(60) NOT NULL,
    PhoneNumber VARCHAR(20) NOT NULL,
    Extension   INT NULL
);

INSERT INTO dbo.Customers (ID, FirstName, Lastname, PhoneNumber, Extension)
VALUES
    (1, N'Hope',     N'Ragabash',  '(123)555-0111', NULL),
    (2, N'Luna',     N'Faltor',    '(123)555-0112', NULL),
    (3, N'Mickey',   N'Sassafras', '(123)555-0113', 12),
    (4, N'Minne',    N'Hemingway', '(123)555-0114', 77),
    (5, N'Sherlock', N'Steam',     '(123)555-0115', NULL);
GO

-- STEP 7: ORDERS -- SUPPORTS THE CUSTOMER / ORDERS LEFT JOIN QUESTION
-- At least one customer has no order, so LEFT and INNER JOIN differ.
CREATE TABLE dbo.Orders
(
    OrderID     INT NOT NULL PRIMARY KEY,
    CustomerID  INT NOT NULL,
    OrderDate   DATE NOT NULL,
    TotalAmount DECIMAL(10,2) NOT NULL,
    CONSTRAINT FK_L5_Orders_Customers FOREIGN KEY (CustomerID)
        REFERENCES dbo.Customers(ID)
);

INSERT INTO dbo.Orders (OrderID, CustomerID, OrderDate, TotalAmount)
VALUES
    (101, 1, '2026-02-05', 25.00),
    (102, 1, '2026-02-17', 14.50),
    (103, 2, '2026-03-01', 80.00),
    (104, 3, '2026-03-11', 15.75),
    (105, 4, '2026-04-02', 47.20);
GO

-- STEP 8: MOVIE -- SUPPORTS THE GROUP BY / HAVING EXAM QUESTION
-- The title 'Sample Movie' appears exactly once.
CREATE TABLE dbo.Movie
(
    MovieID INT NOT NULL PRIMARY KEY,
    Title   NVARCHAR(120) NOT NULL,
    ReleaseYear INT NOT NULL
);

INSERT INTO dbo.Movie (MovieID, Title, ReleaseYear)
VALUES
    (1, N'Sample Movie',       2020),
    (2, N'The Blue Planet',    2019),
    (3, N'The Blue Planet',    2021),
    (4, N'Summer Adventure',   2022),
    (5, N'The Hidden City',    2023);
GO

-- STEP 9: STUDENTS / COURSES / ENROLLMENTS -- SUPPORTS THREE-TABLE JOIN
-- Student values are from Lesson 4; courses/enrollments are sample data.
CREATE TABLE dbo.Students
(
    StudentID INT NOT NULL PRIMARY KEY,
    FirstName NVARCHAR(40) NOT NULL,
    LastName  NVARCHAR(40) NOT NULL,
    Age       INT NOT NULL,
    Grade     DECIMAL(3,1) NULL,
    City      NVARCHAR(50) NOT NULL
);

INSERT INTO dbo.Students (StudentID, FirstName, LastName, Age, Grade, City)
VALUES
    (1, N'Alice',  N'Johnson', 14, 8.5,  N'New York'),
    (2, N'Bob',    N'Smith',   14, 9.1,  N'Chicago'),
    (3, N'Alice',  N'Brown',   15, 7.3,  N'New York'),
    (4, N'Daniel', N'Miller',  16, 8.5,  N'Boston'),
    (5, N'Ella',   N'White',   14, NULL, N'Chicago');

CREATE TABLE dbo.Courses
(
    CourseID   INT NOT NULL PRIMARY KEY,
    CourseName NVARCHAR(100) NOT NULL
);

INSERT INTO dbo.Courses (CourseID, CourseName)
VALUES
    (101, N'SQL Basics'),
    (102, N'Database Design'),
    (103, N'Data Analysis');

CREATE TABLE dbo.Enrollments
(
    EnrollmentID INT NOT NULL PRIMARY KEY,
    StudentID    INT NOT NULL,
    CourseID     INT NOT NULL,
    Grade        DECIMAL(3,1) NULL,
    CONSTRAINT FK_L5_Enrollment_Student FOREIGN KEY (StudentID)
        REFERENCES dbo.Students(StudentID),
    CONSTRAINT FK_L5_Enrollment_Course FOREIGN KEY (CourseID)
        REFERENCES dbo.Courses(CourseID)
);

INSERT INTO dbo.Enrollments (EnrollmentID, StudentID, CourseID, Grade)
VALUES
    (1, 1, 101, 9.5),
    (2, 1, 102, 8.7),
    (3, 2, 101, 9.0),
    (4, 2, 103, 8.4),
    (5, 3, 102, 7.6),
    (6, 4, 101, 8.2),
    (7, 4, 103, 9.3),
    (8, 5, 103, NULL);
GO

-- STEP 10: CHECK THAT SETUP WORKED
-- The alias TotalRows is deliberately used instead of reserved word ROWCOUNT.
SELECT N'CarRentalss' AS TableName, COUNT(*) AS TotalRows FROM dbo.CarRentalss
UNION ALL SELECT N'Locations',   COUNT(*) FROM dbo.Locations
UNION ALL SELECT N'Product',     COUNT(*) FROM dbo.Product
UNION ALL SELECT N'Customers',   COUNT(*) FROM dbo.Customers
UNION ALL SELECT N'Orders',      COUNT(*) FROM dbo.Orders
UNION ALL SELECT N'Movie',       COUNT(*) FROM dbo.Movie
UNION ALL SELECT N'Students',    COUNT(*) FROM dbo.Students
UNION ALL SELECT N'Courses',     COUNT(*) FROM dbo.Courses
UNION ALL SELECT N'Enrollments', COUNT(*) FROM dbo.Enrollments
ORDER BY TableName;
GO

PRINT N'Lesson 5 setup finished. Database: Lesson5Practice';
PRINT N'To practice: USE Lesson5Practice; SELECT * FROM dbo.CarRentalss;';
GO
