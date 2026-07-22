SELECT * from Orders;
SELECT TOP 10 * FROM Orders;
SELECT TotalPrice , Product FROM Orders;
SELECT TOP 10 TotalPrice, Product FROM Orders;
SELECT DISTINCT PaymentMethod
FROM Orders;
SELECT * FROM Orders
Where PaymentMethod='Debit Card';
SELECT *
FROM Orders
WHERE Product = 'Laptop';
SELECT *
FROM Orders
WHERE TotalPrice < 5000;
SELECT TOP 10 * FROM Orders 
Where TotalPrice < 5000;
SELECT *
FROM Orders
WHERE Quantity = 3;
SELECT * FROM Orders 
Where TotalPrice > 2000 AND
PaymentMethod = 'Debit Card';
SELECT TOP 10 * FROM Orders 
Where Quantity >= 3 AND TotalPrice > 2000;
SELECT * FROM Orders 
Where PaymentMethod IN ('Cash','Online','PayPal');
SELECT *
FROM Orders
WHERE Product LIKE 'l%';
SELECT Product , TotalPrice  FROM Orders
ORDER BY TotalPrice;
SELECT Product ,TotalPrice FROM Orders
ORDER BY TotalPrice DESC;
SELECT *
FROM Orders
WHERE Quantity >= 2
ORDER BY TotalPrice DESC
SELECT COUNT(*) 
FROM Orders;
SELECT SUM(TotalPrice)
FROM Orders;
SELECT AVG(TotalPrice)
FROM Orders;
SELECT MIN(TotalPrice)
FROM Orders;
SELECT MAX(TotalPrice)
FROM Orders;
SELECT
    COUNT(*) AS TotalOrders,
    SUM(TotalPrice) AS TotalRevenue,
    AVG(TotalPrice) AS AverageOrderValue,
    MIN(TotalPrice) AS LowestOrder,
    MAX(TotalPrice) AS HighestOrder
FROM Orders;
SELECT Product , COUNT(*) AS TotalOrders 
FROM Orders GROUP BY Product;
SELECT Product , SUM(TotalPrice)AS REVENUE
FROM Orders GROUP BY Product;
SELECT Product , AVG(TotalPrice)AS AVERAGE
FROM Orders GROUP BY Product;
SELECT OrderStatus,
       COUNT(*) AS TotalOrders
FROM Orders
GROUP BY OrderStatus;
SELECT Product,
       COUNT(*) AS TotalOrders
FROM Orders
GROUP BY Product
ORDER BY TotalOrders DESC;

SELECT Product , COUNT(*) AS REVENUE 
FROM Orders GROUP BY Product 
HAVING COUNT(*)> 5;

SELECT TOP 5 Product,
SUM(TotalPrice) AS REVENUE 
FROM Orders 
GROUP BY Product
Order by REVENUE DESC 

SELECT
    COUNT(*) AS TotalOrders,
    SUM(TotalPrice) AS TotalRevenue,
    ROUND(AVG(TotalPrice), 2) AS AverageOrderValue,
    SUM(Quantity) AS TotalQuantitySold
FROM Orders;