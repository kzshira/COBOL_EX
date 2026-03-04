SELECT 
    o.OrderID,
    c.Name AS CustomerName,
    c.Prefecture,
    o.OrderDate,
    o.TotalAmount
FROM Orders o
JOIN Customers c ON o.CustomerID = c.CustomerID;