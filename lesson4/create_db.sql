-- 1. CREATE THE DATABASE (only if needed)
IF DB_ID(N'Lesson4Practice') IS NULL
BEGIN
    CREATE DATABASE [Lesson4Practice];
END;
GO

USE [Lesson4Practice];
GO

-- 2. REMOVE PREVIOUS *PRACTICE* OBJECTS, SO THE SCRIPT CAN BE RE-RUN
IF OBJECT_ID(N'dbo.CarRentals', N'V') IS NOT NULL DROP VIEW dbo.CarRentals;
IF OBJECT_ID(N'dbo.CarRentalss', N'U') IS NOT NULL DROP TABLE dbo.CarRentalss;
IF OBJECT_ID(N'dbo.Building', N'U') IS NOT NULL DROP TABLE dbo.Building;
IF OBJECT_ID(N'dbo.Products', N'U') IS NOT NULL DROP TABLE dbo.Products;
IF OBJECT_ID(N'dbo.Product', N'U') IS NOT NULL DROP TABLE dbo.Product;
IF OBJECT_ID(N'dbo.SongInformation', N'U') IS NOT NULL DROP TABLE dbo.SongInformation;
IF OBJECT_ID(N'dbo.Orders', N'U') IS NOT NULL DROP TABLE dbo.Orders;
IF OBJECT_ID(N'dbo.Students', N'U') IS NOT NULL DROP TABLE dbo.Students;
GO

-- 3. STUDENTS: values shown in the actual lesson screenshots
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
GO

-- 4. ORDERS: useful for excluding TX and AZ (illustrative records)
CREATE TABLE dbo.Orders
(
    OrderID       INT NOT NULL PRIMARY KEY,
    CustomerName  NVARCHAR(80) NOT NULL,
    Ship_State    CHAR(2) NOT NULL,
    OrderDate     DATE NOT NULL
);

INSERT INTO dbo.Orders (OrderID, CustomerName, Ship_State, OrderDate)
VALUES
    (101, N'Emma Lee',       'TX', '2025-01-12'),
    (102, N'Noah Patel',     'CA', '2025-02-02'),
    (103, N'Olivia Clark',   'AZ', '2025-02-10'),
    (104, N'Alice Johnson',  'NY', '2025-03-05'),
    (105, N'Mia Garcia',     'FL', '2025-03-11'),
    (106, N'Liam Brown',     'TX', '2025-04-22'),
    (107, N'Sophia Wilson',  'WA', '2025-04-23'),
    (108, N'Ethan White',    'AZ', '2025-05-01'),
    (109, N'Ava Scott',      'IL', '2025-05-16'),
    (110, N'James Smith',    'MA', '2025-06-03');
GO

-- 5. SONGINFORMATION: types match the slide; rows are illustrative
CREATE TABLE dbo.SongInformation
(
    Name         VARCHAR(255) NOT NULL,
    Singer       VARCHAR(255) NOT NULL,
    YearWritten  DATE NOT NULL,
    CDsSold      INT NOT NULL
);

INSERT INTO dbo.SongInformation (Name, Singer, YearWritten, CDsSold)
VALUES
    ('Sunrise Drive',      'The Skylines',   '2018-04-12', 1250),
    ('Blue River',         'Maya Reed',      '2019-07-01',  820),
    ('Midnight Lights',    'Jordan Wells',   '2020-02-18', 2500),
    ('Summer Rain',        'Elena Brooks',   '2021-06-21', 1000),
    ('Ocean Road',         'The Skylines',   '2022-03-08',  450),
    ('Dancing in Autumn',  'Olivia Rose',    '2023-09-15', 1505),
    ('After the Storm',    'Maya Reed',      '2024-11-02',  999);
GO

-- 6. PRODUCT (singular): exact IDs, names, quantities from slide 26
--    An item with Quantity = 0 is NOT NULL: it should be returned by IS NOT NULL.
CREATE TABLE dbo.Product
(
    ID       INT NOT NULL PRIMARY KEY,
    Name     NVARCHAR(60) NOT NULL,
    Quantity INT NULL
);

-- Each example is a complete statement. Execute the whole script, not one value row.
INSERT INTO dbo.Product (ID, Name, Quantity) VALUES (1234, N'Apples',  33);
INSERT INTO dbo.Product (ID, Name, Quantity) VALUES (2615, N'Oranges', 0);
INSERT INTO dbo.Product (ID, Name, Quantity) VALUES (3781, N'Pears',   29);
INSERT INTO dbo.Product (ID, Name, Quantity) VALUES (4589, N'Plums',   NULL);
GO

-- 7. PRODUCTS (plural): product names, descriptions, prices from slide 38
--    A case-insensitive column collation makes LIKE '%chocolate%' work
--    consistently, including on SQL Server instances with case-sensitive defaults.
CREATE TABLE dbo.Products
(
    ItemNumber      INT NOT NULL PRIMARY KEY,
    ItemName        NVARCHAR(120) NOT NULL,
    ItemDescription NVARCHAR(500) COLLATE Latin1_General_100_CI_AS NOT NULL,
    Price           DECIMAL(10,2) NOT NULL
);

INSERT INTO dbo.Products (ItemNumber, ItemName, ItemDescription, Price)
VALUES
    (1, N'Bonbon Box',
        N'Chocolate Truffles, Black Forest Truffles, and Cherry Bonbons', 24.95),
    (2, N'Brownie Mini Bites',
        N'Caramel Nut, German Chocolate, Chocolate Swirl, and Double Dutch Brownies', 14.95),
    (3, N'Cappuccino Companion Collection',
        N'Tasty treats to accompany your favorite java, Includes Strawberry Thumbprints, Chocolate Chip Cookies, and Biscotti.', 21.50),
    (4, N'Citrus Cooler Gift Box',
        N'Refreshing citrus cookies, including Orange Chiffon Meltaways, Key Lime Bars, Lemon Coolers, and Tangerine Coconut Smoothies', 19.99),
    (5, N'Fruit Jewels Assortment',
        N'Fruity Favorites, including Apricot Jewels, Cherry Bonbons, Coconut Patties, and Strawberry Thumbprints', 29.99);
GO

-- 8. CARRENTALSS: illustrative dataset, because slide 39 has no insert code
--    The first five TotalCost values reproduce the CAST example screenshot.
--    Some dates are relative to today so GETDATE practice remains useful.
--    NULL ReturnDate means the rental has not yet been returned.
CREATE TABLE dbo.CarRentalss
(
    RentalID     INT NOT NULL PRIMARY KEY,
    CustomerName NVARCHAR(100) NOT NULL,
    CarModel     NVARCHAR(100) NOT NULL,
    DailyRate    DECIMAL(10,2) NOT NULL,
    RentalDate   DATE NOT NULL,
    ReturnDate   DATE NULL,
    TotalCost    DECIMAL(10,2) NULL
);

INSERT INTO dbo.CarRentalss
    (RentalID, CustomerName, CarModel, DailyRate, RentalDate, ReturnDate, TotalCost)
VALUES
    ( 1, N'Emma Lee',      N'Toyota Corolla',    69.00, '2025-08-01', '2025-08-08',  483.00),
    ( 2, N'Olivia Clark',  N'Volkswagen Golf',  97.13, '2025-08-12', '2025-08-14',  194.26),
    ( 3, N'Alice Johnson', N'Honda Civic',      45.61, '2025-09-01', '2025-09-03',   91.22),
    ( 4, N'Olivia Clark',  N'Ford Fiesta',      36.31, '2025-09-09', '2025-09-13',  145.24),
    ( 5, N'Alice Johnson', N'BMW 5 Series',    145.58, '2025-10-03', '2025-10-12', 1310.21),
    ( 6, N'Noah Patel',    N'Toyota Prius',     58.00,
            DATEADD(DAY, -20, CONVERT(date, GETDATE())),
            DATEADD(DAY, -17, CONVERT(date, GETDATE())), 174.00),
    ( 7, N'Mia Garcia',    N'Volkswagen Polo', 45.00,
            DATEADD(DAY, -2, CONVERT(date, GETDATE())),
            DATEADD(DAY,  3, CONVERT(date, GETDATE())), 225.00),
    ( 8, N'Liam Brown',    N'BMW X3',         120.00,
            DATEADD(DAY,  1, CONVERT(date, GETDATE())),
            DATEADD(DAY,  4, CONVERT(date, GETDATE())), 360.00),
    ( 9, N'Sophia Wilson', N'Hyundai Tucson',  62.50,
            DATEADD(DAY, -7, CONVERT(date, GETDATE())), NULL, NULL),
    (10, N'Ethan White',   N'Ford Focus',      52.00,
            DATEADD(DAY, -11, CONVERT(date, GETDATE())),
            DATEADD(DAY, -6, CONVERT(date, GETDATE())), 260.00),
    (11, N'Ava Scott',     N'Audi A4',         95.00,
            DATEADD(DAY, -1, CONVERT(date, GETDATE())),
            DATEADD(DAY,  1, CONVERT(date, GETDATE())), 190.00),
    (12, N'James Smith',   N'Honda Civic',     55.00,
            DATEADD(DAY, -8, CONVERT(date, GETDATE())),
            DATEADD(DAY, -6, CONVERT(date, GETDATE())), 110.00);
GO

-- Optional, easier-to-spell view. The lesson itself says "CarRentalss".
CREATE VIEW dbo.CarRentals
AS
SELECT RentalID, CustomerName, CarModel, DailyRate,
       RentalDate, ReturnDate, TotalCost
FROM dbo.CarRentalss;
GO

-- 9. BUILDING: optional rows because this table is named in slide 11,
--    even though the multiple-choice question actually queries dbo.Orders.
CREATE TABLE dbo.Building
(
    BuildingID     INT NOT NULL PRIMARY KEY,
    BuildingName   NVARCHAR(100) NOT NULL,
    LastInspection DATE NULL
);

INSERT INTO dbo.Building (BuildingID, BuildingName, LastInspection)
VALUES
    (1, N'North Library',      '2025-01-14'),
    (2, N'Central School',     '2025-03-22'),
    (3, N'West Office Block',  '2025-06-10'),
    (4, N'South Sports Hall',  NULL);
GO

-- 10. VERIFY THE SETUP: the expected record counts are 5, 10, 7, 4, 5, 12, 4.
SELECT N'Students'        AS TableName, COUNT(*) AS TotalRows FROM dbo.Students
UNION ALL SELECT N'Orders',            COUNT(*) FROM dbo.Orders
UNION ALL SELECT N'SongInformation',   COUNT(*) FROM dbo.SongInformation
UNION ALL SELECT N'Product',           COUNT(*) FROM dbo.Product
UNION ALL SELECT N'Products',          COUNT(*) FROM dbo.Products
UNION ALL SELECT N'CarRentalss',       COUNT(*) FROM dbo.CarRentalss
UNION ALL SELECT N'Building',          COUNT(*) FROM dbo.Building;
GO

/*
   You're ready to work through the exercises. Try running these one at a time:

   SELECT * FROM dbo.Students;
   SELECT * FROM dbo.Orders;
   SELECT * FROM dbo.SongInformation;
   SELECT * FROM dbo.Product;
   SELECT * FROM dbo.Products;
   SELECT * FROM dbo.CarRentalss;

   These are only starting points; the WHERE exercises are for you to write.
*/
