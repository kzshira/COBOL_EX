SELECT 
    oi.OrderItemID,
    oi.OrderID,
    p.ProductName,
    oi.Quantity,
    oi.UnitPrice,
    oi.Quantity * oi.UnitPrice AS SubTotal
FROM OrderItems oi
JOIN Products p ON oi.ProductID = p.ProductID;