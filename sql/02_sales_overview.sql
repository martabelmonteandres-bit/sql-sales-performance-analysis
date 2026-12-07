
-- 1. Explore customer orders

SELECT
    Customers.CustomerID,
    Customers.CompanyName,
    Orders.OrderID,
    Orders.OrderDate
FROM Customers
INNER JOIN Orders
    ON Customers.CustomerID = Orders.CustomerID
LIMIT 10;


-- 2. Explore order details

SELECT
    Orders.OrderID,
    Orders.OrderDate,
    "Order Details".ProductID,
    "Order Details".UnitPrice,
    "Order Details".Quantity,
    "Order Details".Discount
FROM Orders
INNER JOIN "Order Details"
    ON Orders.OrderID = "Order Details".OrderID
LIMIT 10;
