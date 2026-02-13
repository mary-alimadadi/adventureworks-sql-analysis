USE AdventureWorks2019;
GO

-- View: sales lines enriched
CREATE  VIEW Sales.vw_SalesLinesEnriched
AS
SELECT
  h.SalesOrderID,
  h.OrderDate,
  h.CustomerID,
  h.TerritoryID,
  d.ProductID,
  p.Name AS ProductName,
  d.OrderQty,
  d.UnitPrice,
  d.LineTotal
FROM Sales.SalesOrderHeader h
JOIN Sales.SalesOrderDetail d
  ON h.SalesOrderID = d.SalesOrderID
JOIN Production.Product p
  ON d.ProductID = p.ProductID;
GO

SELECT TOP 20 * FROM Sales.vw_SalesLinesEnriched;

-- Simple scalar function
CREATE FUNCTION dbo.fn_TotalPrice (@unitprice MONEY, @qty INT)
RETURNS MONEY
AS
BEGIN
  RETURN @unitprice * @qty;
END;
GO

SELECT TOP 20
  SalesOrderID,
  UnitPrice,
  OrderQty,
  dbo.fn_TotalPrice(UnitPrice, OrderQty) AS TotalPrice
FROM Sales.SalesOrderDetail;
