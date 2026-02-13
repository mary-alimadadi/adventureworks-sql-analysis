USE AdventureWorks2019;
GO

-- Monthly sales trend
SELECT
  YEAR(h.OrderDate) AS [Year],
  MONTH(h.OrderDate) AS [Month],
  SUM(d.LineTotal) AS TotalSales
FROM Sales.SalesOrderHeader h
JOIN Sales.SalesOrderDetail d
  ON h.SalesOrderID = d.SalesOrderID
GROUP BY YEAR(h.OrderDate), MONTH(h.OrderDate)
ORDER BY [Year], [Month];

-- Top 10 products by sales
SELECT TOP 10
  d.ProductID,
  p.Name AS ProductName,
  SUM(d.LineTotal) AS TotalSales
FROM Sales.SalesOrderDetail d
JOIN Production.Product p
  ON d.ProductID = p.ProductID
GROUP BY d.ProductID, p.Name
ORDER BY TotalSales DESC;
