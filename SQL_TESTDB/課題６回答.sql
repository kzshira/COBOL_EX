SELECT 
    o.OrderID,
    SUM(oi.Quantity * oi.UnitPrice) AS ActualSales
FROM Orders o
JOIN OrderItems oi ON o.OrderID = oi.OrderID
GROUP BY o.OrderID
ORDER BY o.OrderID;