
-- 1. Explore database tables

SELECT
    table_name
FROM information_schema.tables
WHERE table_schema = 'main'
    AND table_type = 'BASE TABLE'
ORDER BY table_name;


-- 2. Explore customers

SELECT *
FROM Customers
LIMIT 5;


-- 3. Explore orders

SELECT *
FROM Orders
LIMIT 5;


-- 4. Explore order details

SELECT *
FROM "Order Details"
LIMIT 5;


-- 5. Explore products

SELECT *
FROM Products
LIMIT 5;


-- 6. Explore categories

SELECT *
FROM Categories
LIMIT 5;


-- 7. Explore employees

SELECT *
FROM Employees
LIMIT 5;


-- 8. Explore shippers

SELECT *
FROM Shippers;
