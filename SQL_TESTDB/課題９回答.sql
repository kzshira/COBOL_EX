SELECT TOP 1
    p.ProductID,
    p.ProductName,
    SUM(oi.Quantity) AS TotalQuantity
FROM Orders o
JOIN OrderItems oi ON o.OrderID = oi.OrderID
JOIN Products p ON oi.ProductID = p.ProductID
WHERE YEAR(o.OrderDate) = 2025
GROUP BY p.ProductID, p.ProductName
ORDER BY TotalQuantity DESC;