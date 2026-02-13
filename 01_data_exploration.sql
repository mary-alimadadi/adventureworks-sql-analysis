USE AdventureWorks2019;
GO

-- 1) Date range of orders
SELECT 
  MIN(OrderDate) AS MinOrderDate,
  MAX(OrderDate) AS MaxOrderDate
FROM Sales.SalesOrderHeader;

-- 2) Total number of orders
SELECT COUNT(*) AS OrdersCount
FROM Sales.SalesOrderHeader;

-- 3) Total number of customers
SELECT COUNT(*) AS CustomersCount
FROM Sales.Customer;

-- 4) Total number of products
SELECT COUNT(*) AS ProductsCount
FROM Production.Product;
