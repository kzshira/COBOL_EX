SELECT 
    oi.OrderID,
    COUNT(*) AS ItemCount
FROM OrderItems oi
GROUP BY oi.OrderID
HAVING COUNT(*) >= 2
ORDER BY oi.OrderID;