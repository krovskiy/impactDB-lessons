CREATE DATABASE DBreference;
GO

USE DBreference;
GO

-- 1. Create the parent table
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    Name VARCHAR(100)
);

-- 2. Create the child table
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT NOT NULL,

    FOREIGN KEY (CustomerID)
        REFERENCES Customers(CustomerID)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

-- 3. Insert sample data
INSERT INTO Customers (CustomerID, Name)
VALUES (1, 'Alice'), (2, 'Bob');

INSERT INTO Orders (OrderID, CustomerID)
VALUES (101, 1), (102, 2);

SELECT * FROM Customers;
SELECT * FROM Orders;

-- 4. Test referential integrity
-- This should fail because CustomerID 99 does not exist

INSERT INTO Orders (OrderID, CustomerID)
VALUES (103, 99);
GO

-- 5. Test ON UPDATE CASCADE
-- Alice's ID changes from 1 to 10

UPDATE Customers
SET CustomerID = 10
WHERE CustomerID = 1;

SELECT * FROM Customers;
SELECT * FROM Orders;

-- 6. Test ON DELETE CASCADE
-- Delete Bob and automatically delete his orders

DELETE FROM Customers
WHERE CustomerID = 2;

SELECT * FROM Customers;
SELECT * FROM Orders;