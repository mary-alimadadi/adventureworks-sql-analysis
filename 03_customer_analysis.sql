USE AdventureWorks2019;
GO

-- Top 20 customers by total sales + order count
SELECT TOP 20
  h.CustomerID,
  SUM(d.LineTotal) AS TotalSales,
  COUNT(DISTINCT h.SalesOrderID) AS OrdersCount
FROM Sales.SalesOrderHeader h
JOIN Sales.SalesOrderDetail d
  ON h.SalesOrderID = d.SalesOrderID
GROUP BY h.CustomerID
ORDER BY TotalSales DESC;

