
-- 1. Identify high-value customers

SELECT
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
GROUP BY Customers.CompanyName
HAVING SUM(
    "Order Details".UnitPrice
    * "Order Details".Quantity
    * (1 - "Order Details".Discount)
) > 50000
ORDER BY TotalSales DESC;


-- 2. Identify products with low sales

SELECT
    Products.ProductName,
    ROUND(
        SUM(
            "Order Details".UnitPrice
            * "Order Details".Quantity
            * (1 - "Order Details".Discount)
        ),
        2
    ) AS TotalSales
FROM Products
INNER JOIN "Order Details"
    ON Products.ProductID = "Order Details".ProductID
GROUP BY Products.ProductName
HAVING SUM(
    "Order Details".UnitPrice
    * "Order Details".Quantity
    * (1 - "Order Details".Discount)
) < 2000
ORDER BY TotalSales;


-- 3. Identify orders with high value

SELECT
    Orders.OrderID,
    Orders.OrderDate,
    ROUND(
        SUM(
            "Order Details".UnitPrice
            * "Order Details".Quantity
            * (1 - "Order Details".Discount)
        ),
        2
    ) AS OrderValue
FROM Orders
INNER JOIN "Order Details"
    ON Orders.OrderID = "Order Details".OrderID
GROUP BY
    Orders.OrderID,
    Orders.OrderDate
HAVING SUM(
    "Order Details".UnitPrice
    * "Order Details".Quantity
    * (1 - "Order Details".Discount)
) > 10000
ORDER BY OrderValue DESC;
