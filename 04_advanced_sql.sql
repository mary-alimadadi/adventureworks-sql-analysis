USE AdventureWorks2019;
GO

-- Top customer per territory (CTE + ROW_NUMBER)
WITH C AS (
  SELECT
    h.TerritoryID,
    h.CustomerID,
    SUM(d.LineTotal) AS TotalSales
  FROM Sales.SalesOrderHeader h
  JOIN Sales.SalesOrderDetail d
    ON h.SalesOrderID = d.SalesOrderID
  GROUP BY h.TerritoryID, h.CustomerID
),
R AS (
  SELECT
    *,
    ROW_NUMBER() OVER (PARTITION BY TerritoryID ORDER BY TotalSales DESC) AS rn
  FROM C
)
SELECT TerritoryID, CustomerID, TotalSales
FROM R
WHERE rn = 1
ORDER BY TerritoryID;

-- Sales by year/month with grand totals (ROLLUP)
SELECT
  YEAR(h.OrderDate) AS [Year],
  MONTH(h.OrderDate) AS [Month],
  SUM(d.LineTotal) AS TotalSales
FROM Sales.SalesOrderHeader h
JOIN Sales.SalesOrderDetail d
  ON h.SalesOrderID = d.SalesOrderID
GROUP BY ROLLUP (YEAR(h.OrderDate), MONTH(h.OrderDate))

