SELECT 
    c.CustomerID,
    c.Name AS CustomerName,
    SUM(oi.Quantity * oi.UnitPrice) AS TotalSales
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
JOIN OrderItems oi ON o.OrderID = oi.OrderID
GROUP BY c.CustomerID, c.Name
ORDER BY TotalSales DESC;