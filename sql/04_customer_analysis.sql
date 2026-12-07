
-- 1. Calculate total customers

SELECT
    COUNT(*) AS TotalCustomers
FROM Customers;


-- 2. Calculate sales by customer

SELECT
    Customers.CustomerID,
    Customers.CompanyName,
    ROUND(
        SUM(
            "Order Details".UnitPrice
            * "Order Details".Quantity
            * (1 - "Order Details".Discount)
        ),
        2
    ) AS TotalSales
FROM Customers
INNER JOIN Orders
    ON Customers.CustomerID = Orders.CustomerID
INNER JOIN "Order Details"
    ON Orders.OrderID = "Order Details".OrderID
GROUP BY
    Customers.CustomerID,
    Customers.CompanyName
ORDER BY TotalSales DESC;


-- 3. Calculate orders by customer

SELECT
    Customers.CustomerID,
    Customers.CompanyName,
    COUNT(Orders.OrderID) AS TotalOrders
FROM Customers
INNER JOIN Orders
    ON Customers.CustomerID = Orders.CustomerID
GROUP BY
    Customers.CustomerID,
    Customers.CompanyName
ORDER BY TotalOrders DESC;


-- 4. Calculate average order value by customer

SELECT
    Customers.CustomerID,
    Customers.CompanyName,
    ROUND(
        SUM(
            "Order Details".UnitPrice
            * "Order Details".Quantity
            * (1 - "Order Details".Discount)
        ) / COUNT(DISTINCT Orders.OrderID),
        2
    ) AS AverageOrderValue
FROM Customers
INNER JOIN Orders
    ON Customers.CustomerID = Orders.CustomerID
INNER JOIN "Order Details"
    ON Orders.OrderID = "Order Details".OrderID
GROUP BY
    Customers.CustomerID,
    Customers.CompanyName
ORDER BY AverageOrderValue DESC;
