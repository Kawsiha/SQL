-- 1. Retrieve Employees in Finance Department
-- Incorrect Code
SELECT name, salary 
FROM employees
WHERE department_id = 102;

-- 2. Calculate Total Sales for Each Customer
-- Incorrect Code
SELECT SUM(amount) AS total_sales
FROM sales;

-- 3. Find Products Priced Over the Average Price
-- Incorrect Code
SELECT product_name, price FROM products
WHERE price > (select AVG(price) FROM products);

-- 4. Get Customers Who Have Placed Orders Over 1000
-- Incorrect Code
SELECT DISTINCT customer_name
FROM orders
WHERE order_amount >= 1000;

-- 5. Find Total Sales for Each Customer
-- Incorrect Code
SELECT customer_id, SUM(amount) 
FROM sales group by customer_id;  -- Missing GROUP BY for aggregation