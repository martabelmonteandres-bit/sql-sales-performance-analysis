
-- 1. Calculate total sales

SELECT
    ROUND(
        SUM(UnitPrice * Quantity * (1 - Discount)),
        2
    ) AS TotalSales
FROM "Order Details";


-- 2. Calculate total orders

SELECT
    COUNT(DISTINCT OrderID) AS TotalOrders
FROM Orders;


-- 3. Calculate average order value

SELECT
    ROUND(
        SUM(UnitPrice * Quantity * (1 - Discount))
        / COUNT(DISTINCT OrderID),
        2
    ) AS AverageOrderValue
FROM "Order Details";


-- 4. Calculate sales by product

SELECT
    Products.ProductID,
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
GROUP BY
    Products.ProductID,
    Products.ProductName
ORDER BY TotalSales DESC;


-- 5. Calculate sales by category

SELECT
    Categories.CategoryName,
    ROUND(
        SUM(
            "Order Details".UnitPrice
            * "Order Details".Quantity
            * (1 - "Order Details".Discount)
        ),
        2
    ) AS TotalSales
FROM Categories
INNER JOIN Products
    ON Categories.CategoryID = Products.CategoryID
INNER JOIN "Order Details"
    ON Products.ProductID = "Order Details".ProductID
GROUP BY Categories.CategoryName
ORDER BY TotalSales DESC;


-- 6. Calculate quantity sold by product

SELECT
    Products.ProductID,
    Products.ProductName,
    SUM("Order Details".Quantity) AS TotalQuantity
FROM Products
INNER JOIN "Order Details"
    ON Products.ProductID = "Order Details".ProductID
GROUP BY
    Products.ProductID,
    Products.ProductName
ORDER BY TotalQuantity DESC;



-- 7. Calculate percentage of sales by category

SELECT
    Categories.CategoryName,
    ROUND(
        SUM(
            "Order Details".UnitPrice
            * "Order Details".Quantity
            * (1 - "Order Details".Discount)
        ),
        2
    ) AS TotalSales,
    ROUND(
        SUM(
            "Order Details".UnitPrice
            * "Order Details".Quantity
            * (1 - "Order Details".Discount)
        ) * 100
        / (SELECT SUM(
            UnitPrice * Quantity * (1 - Discount)
        )
        FROM "Order Details"),
        2
    ) AS SalesPercentage
FROM Categories
INNER JOIN Products
    ON Categories.CategoryID = Products.CategoryID
INNER JOIN "Order Details"
    ON Products.ProductID = "Order Details".ProductID
GROUP BY Categories.CategoryName
ORDER BY TotalSales DESC;

