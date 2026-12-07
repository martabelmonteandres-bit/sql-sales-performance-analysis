
-- 1. Calculate orders by year

SELECT
    YEAR(OrderDate) AS OrderYear,
    COUNT(OrderID) AS TotalOrders
FROM Orders
GROUP BY YEAR(OrderDate)
ORDER BY OrderYear;


-- 2. Calculate orders by month

SELECT
    YEAR(OrderDate) AS OrderYear,
    MONTH(OrderDate) AS OrderMonth,
    COUNT(OrderID) AS TotalOrders
FROM Orders
GROUP BY
    YEAR(OrderDate),
    MONTH(OrderDate)
ORDER BY
    OrderYear,
    OrderMonth;


-- 3. Calculate monthly sales

SELECT
    YEAR(Orders.OrderDate) AS OrderYear,
    MONTH(Orders.OrderDate) AS OrderMonth,
    ROUND(
        SUM(
            "Order Details".UnitPrice
            * "Order Details".Quantity
            * (1 - "Order Details".Discount)
        ),
        2
    ) AS TotalSales
FROM Orders
INNER JOIN "Order Details"
    ON Orders.OrderID = "Order Details".OrderID
GROUP BY
    YEAR(Orders.OrderDate),
    MONTH(Orders.OrderDate)
ORDER BY
    OrderYear,
    OrderMonth;
