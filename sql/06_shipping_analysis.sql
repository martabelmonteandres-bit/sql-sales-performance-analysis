
-- 1. Calculate average delivery time

SELECT
    ROUND(
        AVG(
            DATE_DIFF('day', OrderDate, ShippedDate)
        ),
        2
    ) AS AverageShippingDays
FROM Orders
WHERE ShippedDate IS NOT NULL;


-- 2. Calculate orders by shipping company

SELECT
    Shippers.CompanyName,
    COUNT(Orders.OrderID) AS TotalOrders
FROM Shippers
INNER JOIN Orders
    ON Shippers.ShipperID = Orders.ShipVia
GROUP BY Shippers.CompanyName
ORDER BY TotalOrders DESC;


-- 3. Calculate average shipping time by shipping company

SELECT
    Shippers.CompanyName,
    ROUND(
        AVG(
            DATE_DIFF('day', Orders.OrderDate, Orders.ShippedDate)
        ),
        2
    ) AS AverageShippingDays
FROM Shippers
INNER JOIN Orders
    ON Shippers.ShipperID = Orders.ShipVia
WHERE Orders.ShippedDate IS NOT NULL
GROUP BY Shippers.CompanyName
ORDER BY AverageShippingDays;
