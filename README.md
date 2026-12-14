# Ecommerce_SQL_Database
SQL for Data Analysis (E-Commerce Database)

 Objective

Extract, manipulate, and analyze structured e-commerce data using SQL queries in SQL Server Management Studio (SSMS) (T-SQL) to uncover insights into product pricing, customer behavior, and order revenue.

 Tools Used

Database Engine: Microsoft SQL Server Express

IDE: SQL Server Management Studio (SSMS)

Language: T-SQL (Transact-SQL)

Database Schema (EcommerceDB)

The database consists of four relational tables modeling an e-commerce platform:

Customers: Stores customer profiles (CustomerID, FullName, Email, Country).

Products: Stores product catalog details (ProductID, ProductName, Category, Price).

Orders: Tracks customer transactions (OrderID, CustomerID, OrderDate, TotalAmount).

OrderItems: Junction table linking orders to specific products and quantities (OrderItemID, OrderID, ProductID, Quantity).

SQL Concepts & Analysis Implemented

The Task3_SQL_Analysis.sql script demonstrates the following core data analysis operations:

Data Filtering, Grouping & Sorting (SELECT, WHERE, GROUP BY, ORDER BY): Calculates total products and average price per category for items priced above $15, ordered from highest to lowest average price.

Table Joins (INNER JOIN, LEFT JOIN, RIGHT JOIN):

INNER JOIN: Retrieves customers who have placed at least one order.

LEFT JOIN: Lists all customers, including inactive customers with no orders (NULL order values).

RIGHT JOIN: Displays all recorded orders alongside corresponding customer details.

Subqueries: Identifies high-value customers whose order amounts exceed the overall average order value.

Aggregate Functions (SUM, AVG): Computes overall total revenue and average order value across all transactions.

Views (vw_CustomerSpendSummary): Creates a reusable virtual table summarizing each customer's total order count and total spend (handling NULL totals with ISNULL).

Query Optimization (CREATE INDEX): Adds non-clustered indexes on Orders(CustomerID) and Products(Category) to accelerate join and filtering performance.

 How to Run the Project

Open SQL Server Management Studio (SSMS) and connect to your local SQL Server instance.

Create and switch to the database:

CREATE DATABASE EcommerceDB;
GO
USE EcommerceDB;
GO

