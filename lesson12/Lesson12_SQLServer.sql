
-- ==========================================
-- LESSON 12 - STORED PROCEDURES
-- Microsoft SQL Server
-- ==========================================

-- 1. CREATE DATABASE

USE master;
GO

DROP DATABASE IF EXISTS Lesson12ShopDB;
GO

CREATE DATABASE Lesson12ShopDB;
GO

USE Lesson12ShopDB;
GO

-- ==========================================
-- 2. CREATE TABLES
-- ==========================================

CREATE TABLE Products (
    ProductID INT IDENTITY(1,1) PRIMARY KEY,
    ProductName NVARCHAR(100) NOT NULL,
    Price DECIMAL(10,2) NOT NULL,
    Stock INT NOT NULL
);

CREATE TABLE Orders (
    OrderID INT IDENTITY(1,1) PRIMARY KEY,
    ProductID INT NOT NULL,
    CustomerName NVARCHAR(100) NOT NULL,
    Quantity INT NOT NULL,
    OrderDate DATE DEFAULT GETDATE(),

    FOREIGN KEY (ProductID)
        REFERENCES Products(ProductID)
);

-- ==========================================
-- 3. INSERT SAMPLE DATA
-- ==========================================

INSERT INTO Products
    (ProductName, Price, Stock)
VALUES
    ('Laptop', 1200.00, 10),
    ('Headphones', 150.00, 25),
    ('Keyboard', 70.00, 50),
    ('Smartphone', 900.00, 15),
    ('Monitor', 300.00, 20);

INSERT INTO Orders
    (ProductID, CustomerName, Quantity, OrderDate)
VALUES
    (1, 'Alice', 1, '2026-12-01'),
    (2, 'Bob', 2, '2026-12-02'),
    (1, 'Charlie', 1, '2026-12-03'),
    (3, 'Alice', 3, '2026-12-04'),
    (1, 'David', 2, '2026-12-05'),
    (5, 'Bob', 1, '2026-12-06'),
    (4, 'Maria', 1, '2026-12-07');

SELECT * FROM Products;
SELECT * FROM Orders;
GO

-- ==========================================
-- 4. SYSTEM STORED PROCEDURES
-- ==========================================

EXEC sp_databases;

EXEC sp_help 'Products';

EXEC sp_help 'Orders';
GO

-- ==========================================
-- 5. PROCEDURE WITHOUT PARAMETERS
-- ==========================================

CREATE PROCEDURE ShowAllProducts
AS
BEGIN
    SELECT * FROM Products;
END;
GO

EXEC ShowAllProducts;
GO

-- ==========================================
-- 6. TASK: SHOW ALL ORDERS
-- ==========================================

CREATE PROCEDURE ShowAllOrders
AS
BEGIN
    SELECT * FROM Orders;
END;
GO

EXEC ShowAllOrders;
GO

-- ==========================================
-- 7. PROCEDURE WITH INPUT PARAMETER
-- ==========================================

CREATE PROCEDURE GetProductsByPrice
    @MinPrice DECIMAL(10,2)
AS
BEGIN
    SELECT *
    FROM Products
    WHERE Price >= @MinPrice;
END;
GO

EXEC GetProductsByPrice @MinPrice = 500;

EXEC GetProductsByPrice @MinPrice = 100;
GO

-- ==========================================
-- 8. TASK: GET ORDERS BY CUSTOMER
-- ==========================================

CREATE PROCEDURE GetOrdersByCustomer
    @CustomerName NVARCHAR(100)
AS
BEGIN
    SELECT OrderID,
           ProductID,
           CustomerName,
           Quantity
    FROM Orders
    WHERE CustomerName = @CustomerName;
END;
GO

EXEC GetOrdersByCustomer 'Alice';

EXEC GetOrdersByCustomer 'Bob';
GO

-- ==========================================
-- 9. PROCEDURE WITH OUTPUT PARAMETER
-- ==========================================

CREATE PROCEDURE GetTotalOrders
    @ProductID INT,
    @TotalOrders INT OUTPUT
AS
BEGIN
    SELECT @TotalOrders = COUNT(*)
    FROM Orders
    WHERE ProductID = @ProductID;
END;
GO

DECLARE @Result INT;

EXEC GetTotalOrders
    @ProductID = 1,
    @TotalOrders = @Result OUTPUT;

SELECT @Result AS TotalOrdersForProduct;
GO

-- Expected result: 3

-- ==========================================
-- 10. TASK: TOTAL STOCK VALUE
-- ==========================================

CREATE PROCEDURE GetTotalStockValue
    @TotalValue DECIMAL(18,2) OUTPUT
AS
BEGIN
    SELECT @TotalValue =
        COALESCE(SUM(Price * Stock), 0)
    FROM Products;
END;
GO

DECLARE @StockValue DECIMAL(18,2);

EXEC GetTotalStockValue
    @TotalValue = @StockValue OUTPUT;

SELECT @StockValue AS TotalStockValue;
GO

-- Expected result: 38750.00

-- ==========================================
-- 11. ALTER PROCEDURE
-- Add OrderDate to the result
-- ==========================================

ALTER PROCEDURE GetOrdersByCustomer
    @CustomerName NVARCHAR(100)
AS
BEGIN
    SELECT OrderID,
           ProductID,
           CustomerName,
           Quantity,
           OrderDate
    FROM Orders
    WHERE CustomerName = @CustomerName;
END;
GO

EXEC GetOrdersByCustomer 'Alice';
GO

-- ==========================================
-- 12. DROP PROCEDURE
-- ==========================================

DROP PROCEDURE IF EXISTS ShowAllOrders;
GO

-- The Orders table still exists

SELECT * FROM Orders;
GO

-- ==========================================
-- 13. BONUS: INSERT USING A PROCEDURE
-- ==========================================

CREATE PROCEDURE AddProduct
    @ProductName NVARCHAR(100),
    @Price DECIMAL(10,2),
    @Stock INT
AS
BEGIN
    INSERT INTO Products
        (ProductName, Price, Stock)
    VALUES
        (@ProductName, @Price, @Stock);
END;
GO

EXEC AddProduct 'Mouse', 25.00, 30;

SELECT * FROM Products;
GO

-- ==========================================
-- 14. BONUS: UPDATE USING A PROCEDURE
-- ==========================================

CREATE PROCEDURE UpdateProductPrice
    @ProductID INT,
    @NewPrice DECIMAL(10,2)
AS
BEGIN
    UPDATE Products
    SET Price = @NewPrice
    WHERE ProductID = @ProductID;
END;
GO

EXEC UpdateProductPrice
    @ProductID = 1,
    @NewPrice = 1100.00;

SELECT * FROM Products;
GO

-- ==========================================
-- 15. BONUS: DELETE USING A PROCEDURE
-- ==========================================

CREATE PROCEDURE DeleteProduct
    @ProductID INT
AS
BEGIN
    DELETE FROM Products
    WHERE ProductID = @ProductID;
END;
GO

-- Delete Mouse, which has no orders

EXEC DeleteProduct @ProductID = 6;

SELECT * FROM Products;
GO

-- ==========================================
-- 16. BUILT-IN SQL FUNCTIONS
-- ==========================================

SELECT COUNT(*) AS TotalProducts
FROM Products;

SELECT SUM(Stock) AS TotalStock
FROM Products;

SELECT AVG(Price) AS AveragePrice
FROM Products;

SELECT MIN(Price) AS MinimumPrice,
       MAX(Price) AS MaximumPrice
FROM Products;

SELECT UPPER(ProductName) AS UpperName,
       LOWER(ProductName) AS LowerName,
       LEN(ProductName) AS NameLength
FROM Products;

SELECT GETDATE() AS CurrentDate,
       YEAR(GETDATE()) AS CurrentYear,
       MONTH(GETDATE()) AS CurrentMonth;

SELECT CustomerName,
       COUNT(*) AS TotalOrders
FROM Orders
GROUP BY CustomerName;

SELECT ProductName, Price,
    CASE
        WHEN Price >= 500 THEN 'Expensive'
        ELSE 'Affordable'
    END AS PriceCategory
FROM Products;
GO

-- ==========================================
-- 17. SCALAR FUNCTION
-- ==========================================

CREATE FUNCTION dbo.DoubleNumber(@Number INT)
RETURNS INT
AS
BEGIN
    RETURN @Number * 2;
END;
GO

SELECT dbo.DoubleNumber(5) AS Result;
GO

-- ==========================================
-- 18. TABLE-VALUED FUNCTION
-- ==========================================

CREATE FUNCTION dbo.GetAffordableProducts
(
    @MaxPrice DECIMAL(10,2)
)
RETURNS TABLE
AS
RETURN
(
    SELECT *
    FROM Products
    WHERE Price <= @MaxPrice
);
GO

SELECT *
FROM dbo.GetAffordableProducts(300);
GO

-- ==========================================
-- GAME DB - FINAL PRACTICAL TASK
-- ==========================================

USE master;
GO

DROP DATABASE IF EXISTS GameDB;
GO

CREATE DATABASE GameDB;
GO

USE GameDB;
GO

-- ==========================================
-- 19. CREATE PLAYERS TABLE
-- ==========================================

CREATE TABLE Players (
    PlayerID INT PRIMARY KEY,
    PlayerName VARCHAR(50),
    Score INT
);

INSERT INTO Players VALUES
    (1, 'Alex', 150),
    (2, 'Maria', 300),
    (3, 'David', 200),
    (4, 'Anna', 450),
    (5, 'Max', 100);
GO

-- ==========================================
-- TASK 1: GET ALL PLAYERS
-- ==========================================

CREATE PROCEDURE GetAllPlayers
AS
BEGIN
    SELECT * FROM Players;
END;
GO

EXEC GetAllPlayers;
GO

-- ==========================================
-- TASK 2: GET PLAYER BY ID
-- ==========================================

CREATE PROCEDURE GetPlayerByID
    @PlayerID INT
AS
BEGIN
    SELECT *
    FROM Players
    WHERE PlayerID = @PlayerID;
END;
GO

EXEC GetPlayerByID @PlayerID = 3;
GO

-- ==========================================
-- TASK 3: GET HIGHEST SCORE
-- ==========================================

CREATE PROCEDURE GetHighestScore
    @HighestScore INT OUTPUT
AS
BEGIN
    SELECT @HighestScore = MAX(Score)
    FROM Players;
END;
GO

DECLARE @MaxScore INT;

EXEC GetHighestScore
    @HighestScore = @MaxScore OUTPUT;

SELECT @MaxScore AS HighestScore;
GO

-- Expected result: 450

-- ==========================================
-- TASK 4: ALTER GET ALL PLAYERS
-- ==========================================

ALTER PROCEDURE GetAllPlayers
AS
BEGIN
    SELECT *
    FROM Players
    ORDER BY Score DESC;
END;
GO

EXEC GetAllPlayers;
GO

-- ==========================================
-- END OF LESSON
-- ==========================================
