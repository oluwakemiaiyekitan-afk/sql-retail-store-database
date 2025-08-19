-- 1. Top 5 Best-Selling Products
SELECT p.ProductName, SUM(od.Quantity) AS TotalSold
FROM OrderDetails od
JOIN Products p ON od.ProductID = p.ProductID
GROUP BY p.ProductName
ORDER BY TotalSold DESC
LIMIT 5;

-- 2. Monthly Revenue Report
SELECT DATE_FORMAT(PaymentDate, '%Y-%m') AS Month, 
       SUM(Amount) AS TotalRevenue
FROM Payments
GROUP BY Month
ORDER BY Month;

-- 3. Customer Purchase History (Example for CustomerID = 1)
SELECT c.FirstName, c.LastName, o.OrderID, o.OrderDate, SUM(od.TotalPrice) AS OrderTotal
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
JOIN OrderDetails od ON o.OrderID = od.OrderID
WHERE c.CustomerID = 1
GROUP BY o.OrderID, o.OrderDate;

-- 4. Low Stock Alert
SELECT ProductName, StockQuantity
FROM Products
WHERE StockQuantity < 10;
