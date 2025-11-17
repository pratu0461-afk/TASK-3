-- E-commerce SQL Example File

-- 1. SELECT
SELECT * FROM customers;

-- 2. WHERE
SELECT name, city FROM customers WHERE city = 'Pune';

-- 3. ORDER BY
SELECT name, price FROM products ORDER BY price DESC;

-- 4. GROUP BY
SELECT category, AVG(price) AS avg_price FROM products GROUP BY category;

-- 5. INNER JOIN
SELECT o.order_id, c.name, o.total_amount
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id;

-- 6. LEFT JOIN
SELECT p.name, oi.quantity
FROM products p
LEFT JOIN order_items oi ON p.product_id = oi.product_id;

-- 7. RIGHT JOIN (note: works in MySQL, not SQLite)
SELECT c.name, o.order_id
FROM customers c
RIGHT JOIN orders o ON c.customer_id = o.customer_id;

-- 8. Subquery
SELECT name, price
FROM products
WHERE price > (SELECT AVG(price) FROM products);

-- 9. View creation
CREATE VIEW high_value_orders AS
SELECT order_id, customer_id, total_amount
FROM orders
WHERE total_amount > 1000;

-- 10. Index creation
CREATE INDEX idx_customer_city ON customers(city);
