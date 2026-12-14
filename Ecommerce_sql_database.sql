CREATE DATABASE EcommerceDB;
GO
USE EcommerceDB;
GO

CREATE TABLE Customers ( 
    CustomerID INT PRIMARY KEY IDENTITY(1,1),
    FullName VARCHAR(100),
    Email VARCHAR(100),
    Country VARCHAR(50)
);

CREATE TABLE Products (
    ProductID INT PRIMARY KEY IDENTITY(1,1),
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    Price DECIMAL(10, 2)
);

CREATE TABLE Orders ( 
    OrderID INT PRIMARY KEY IDENTITY(1,1),
    CustomerID INT FOREIGN KEY REFERENCES Customers(CustomerID),
    OrderDate DATE,
    TotalAmount DECIMAL(10, 2)
);

CREATE TABLE OrderItems (
    OrderItemID INT PRIMARY KEY IDENTITY (1,1),
    OrderID INT FOREIGN KEY REFERENCES Orders(OrderID),
    ProductID INT FOREIGN KEY REFERENCES Products(ProductID),
    Quantity INT
);

INSERT INTO Customers (FullName, Email, Country) VALUES
('Aarav Sharma', 'aarav@example.com', 'India'),
('Priya Patel', 'priya@example.com', 'India'),
('John Doe', 'john@example.com', 'India'),
('Sara Khan', NULL, 'UAE');

INSERT INTO Products (ProductName, Category, Price) VALUES
('Wireless Mouse', 'Electronics', 25.00),
('Mechanical Keyboard', 'Electronics', 80.00),
('Desk Lamp', 'HOME', 35.00),
('Notebook set', 'Stationary', 12.00);

INSERT INTO Orders (CustomerID, OrderDate, TotalAMount) VALUES
(1, '2026-01-10', 105.00),
(1, '2026-02-15', 35.00),
(2, '2026-02-20', 80.00);

INSERT INTO OrderItems (OrderID, ProductID, Quantity) VALUES
(1, 1, 1), (1, 2, 1), (2, 3, 1), (3, 2, 1);

USE EcommerceDB;
GO

-- 1. Create Tables inside EcommerceDB
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY IDENTITY(1,1),
    FullName VARCHAR(100),
    Email VARCHAR(100),
    Country VARCHAR(50)
);

CREATE TABLE Products (
    ProductID INT PRIMARY KEY IDENTITY(1,1),
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    Price DECIMAL(10, 2)
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY IDENTITY(1,1),
    CustomerID INT FOREIGN KEY REFERENCES Customers(CustomerID),
    OrderDate DATE,
    TotalAmount DECIMAL(10, 2)
);

CREATE TABLE OrderItems (
    OrderItemID INT PRIMARY KEY IDENTITY(1,1),
    OrderID INT FOREIGN KEY REFERENCES Orders(OrderID),
    ProductID INT FOREIGN KEY REFERENCES Products(ProductID),
    Quantity INT
);

-- 2. Insert Sample Data
INSERT INTO Customers (FullName, Email, Country) VALUES
('Aarav Sharma', 'aarav@example.com', 'India'),
('Priya Patel', 'priya@example.com', 'India'),
('John Doe', 'john@example.com', 'USA'),
('Sara Khan', NULL, 'UAE');

INSERT INTO Products (ProductName, Category, Price) VALUES
('Wireless Mouse', 'Electronics', 25.00),
('Mechanical Keyboard', 'Electronics', 80.00),
('Desk Lamp', 'Home', 35.00),
('Notebook Set', 'Stationery', 12.00);

INSERT INTO Orders (CustomerID, OrderDate, TotalAmount) VALUES
(1, '2026-01-10', 105.00),
(1, '2026-02-15', 35.00),
(2, '2026-02-20', 80.00);

INSERT INTO OrderItems (OrderID, ProductID, Quantity) VALUES
(1, 1, 1), (1, 2, 1), (2, 3, 1), (3, 2, 1);
GO

-- 3. Analysis Queries
-- a. SELECT, WHERE, ORDER BY, GROUP BY
SELECT 
    Category, 
    COUNT(*) AS TotalProducts, 
    AVG(Price) AS AvgPrice
FROM Products
WHERE Price > 15
GROUP BY Category
ORDER BY AvgPrice DESC;

-- b. JOINS (INNER, LEFT, RIGHT)
SELECT c.FullName, o.OrderID, o.OrderDate, o.TotalAmount
FROM Customers c
INNER JOIN Orders o ON c.CustomerID = o.CustomerID;

SELECT c.FullName, o.OrderID, o.TotalAmount
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID;

SELECT c.FullName, o.OrderID, o.TotalAmount
FROM Customers c
RIGHT JOIN Orders o ON c.CustomerID = o.CustomerID;

-- c. Subqueries
SELECT FullName, Email
FROM Customers
WHERE CustomerID IN (
    SELECT CustomerID
    FROM Orders
    WHERE TotalAmount > (SELECT AVG(TotalAmount) FROM Orders)
);

-- d. Aggregate Functions (SUM, AVG)
SELECT 
    SUM(TotalAmount) AS TotalRevenue,
    AVG(TotalAmount) AS AverageOrderValue
FROM Orders;

-- e. Create View for Analysis
GO
CREATE OR ALTER VIEW vw_CustomerSpendSummary AS
SELECT 
    c.CustomerID,
    c.FullName,
    c.Country,
    COUNT(o.OrderID) AS TotalOrders,
    ISNULL(SUM(o.TotalAmount), 0) AS TotalSpent
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerID, c.FullName, c.Country;
GO

SELECT * FROM vw_CustomerSpendSummary;

-- f. Optimize Queries with Indexes
DROP INDEX IF EXISTS IX_Orders_CustomerID ON Orders;
CREATE INDEX IX_Orders_CustomerID ON Orders(CustomerID);

DROP INDEX IF EXISTS IX_Products_Category ON Products;
CREATE INDEX IX_Products_Category ON Products(Category);
