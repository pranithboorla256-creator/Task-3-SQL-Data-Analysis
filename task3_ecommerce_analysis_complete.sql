-- ============================================================
-- TASK 3: SQL FOR DATA ANALYSIS
-- Project: E-commerce Sales Analysis
-- Tool: MySQL Workbench | Database: ecommerce_analysis
-- Prepared by: Boorla Pranith
-- B.Tech – Computer Science and Information Technology
--
-- This script creates a sample e-commerce database, inserts data,
-- and demonstrates basic SQL, aggregates, joins, subqueries,
-- views, indexes and EXPLAIN.
--
-- Safe re-run notes:
--   * Tables are created only if they do not already exist.
--   * INSERT IGNORE avoids duplicate primary-key insert errors.
--   * The view is created or replaced.
--   * Indexes are created only when they do not already exist.
-- ============================================================

-- 1. CREATE AND SELECT DATABASE
CREATE DATABASE IF NOT EXISTS ecommerce_analysis;
USE ecommerce_analysis;

-- 2. CREATE TABLES
CREATE TABLE IF NOT EXISTS customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50),
    email VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

CREATE TABLE IF NOT EXISTS orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    status VARCHAR(30),
    CONSTRAINT fk_orders_customer
        FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);

CREATE TABLE IF NOT EXISTS order_items (
    item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    CONSTRAINT fk_items_order
        FOREIGN KEY (order_id)
        REFERENCES orders(order_id),
    CONSTRAINT fk_items_product
        FOREIGN KEY (product_id)
        REFERENCES products(product_id)
);

-- 3. INSERT SAMPLE DATA
-- INSERT IGNORE prevents duplicate-key errors if this script is rerun.
INSERT IGNORE INTO customers
(customer_id, customer_name, city, email)
VALUES
(1,'Rahul','Hyderabad','rahul@gmail.com'),
(2,'Priya','Chennai','priya@gmail.com'),
(3,'Arjun','Bangalore','arjun@gmail.com'),
(4,'Sneha','Hyderabad','sneha@gmail.com'),
(5,'Kiran','Mumbai','kiran@gmail.com'),
(6,'Anjali','Pune','anjali@gmail.com');

INSERT IGNORE INTO products
(product_id, product_name, category, price)
VALUES
(101,'Laptop','Electronics',55000),
(102,'Mobile','Electronics',25000),
(103,'Headphones','Accessories',2000),
(104,'Keyboard','Accessories',1500),
(105,'Monitor','Electronics',12000),
(106,'Mouse','Accessories',800);

INSERT IGNORE INTO orders
(order_id, customer_id, order_date, status)
VALUES
(1001,1,'2026-01-05','Completed'),
(1002,2,'2026-01-10','Completed'),
(1003,3,'2026-01-15','Completed'),
(1004,1,'2026-02-01','Completed'),
(1005,4,'2026-02-10','Pending'),
(1006,5,'2026-02-15','Completed'),
(1007,2,'2026-03-01','Completed'),
(1008,3,'2026-03-05','Completed');

INSERT IGNORE INTO order_items
(item_id, order_id, product_id, quantity)
VALUES
(1,1001,101,1),
(2,1001,103,2),
(3,1002,102,1),
(4,1002,104,2),
(5,1003,105,1),
(6,1004,103,3),
(7,1004,106,2),
(8,1005,101,1),
(9,1006,102,2),
(10,1007,104,3),
(11,1007,106,1),
(12,1008,105,2);

-- 4. VERIFY TABLE DATA
SELECT * FROM customers;
SELECT * FROM products;
SELECT * FROM orders;
SELECT * FROM order_items;

-- 5. BASIC SQL QUERIES

-- 5.1 Display all customers
SELECT * FROM customers;

-- 5.2 Display all products
SELECT * FROM products;

-- 5.3 Select specific columns
SELECT product_name, price
FROM products;

-- 5.4 Filter products costing more than 1000
SELECT *
FROM products
WHERE price > 1000;

-- 5.5 Sort products from highest to lowest price
SELECT *
FROM products
ORDER BY price DESC;

-- 5.6 Display unique customer cities
SELECT DISTINCT city
FROM customers;

-- 6. AGGREGATE FUNCTIONS AND GROUP BY

-- 6.1 Count customers
SELECT COUNT(*) AS total_customers
FROM customers;

-- 6.2 Calculate average product price
SELECT AVG(price) AS average_price
FROM products;

-- 6.3 Find highest and lowest product prices
SELECT MAX(price) AS highest_price,
       MIN(price) AS lowest_price
FROM products;

-- 6.4 Count products in each category
SELECT category,
       COUNT(*) AS total_products
FROM products
GROUP BY category;

-- 6.5 Calculate revenue by product for completed orders
SELECT p.product_name,
       SUM(oi.quantity * p.price) AS revenue
FROM products p
JOIN order_items oi
    ON p.product_id = oi.product_id
JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.status = 'Completed'
GROUP BY p.product_id, p.product_name
ORDER BY revenue DESC;

-- 6.6 Calculate total revenue from completed orders
SELECT SUM(oi.quantity * p.price) AS total_revenue
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.status = 'Completed';

-- 6.7 Calculate category-wise revenue
SELECT p.category,
       SUM(oi.quantity) AS units_sold,
       SUM(oi.quantity * p.price) AS revenue
FROM products p
JOIN order_items oi
    ON p.product_id = oi.product_id
JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.status = 'Completed'
GROUP BY p.category;

-- 7. JOIN OPERATIONS

-- 7.1 INNER JOIN: customers who have matching orders
SELECT c.customer_name,
       o.order_id,
       o.order_date,
       o.status
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id;

-- 7.2 LEFT JOIN: all customers, including those without orders
SELECT c.customer_name,
       o.order_id
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id;

-- 7.3 RIGHT JOIN: all products, including products without order items
SELECT p.product_name,
       oi.order_id
FROM order_items oi
RIGHT JOIN products p
    ON oi.product_id = p.product_id;

-- 8. SUBQUERIES

-- 8.1 Find products priced above the average product price
SELECT product_name, price
FROM products
WHERE price > (
    SELECT AVG(price)
    FROM products
);

-- 8.2 Find customers who have placed orders
SELECT customer_name
FROM customers
WHERE customer_id IN (
    SELECT customer_id
    FROM orders
);

-- 9. ADDITIONAL BUSINESS ANALYSIS

-- 9.1 Count orders by status
SELECT status,
       COUNT(*) AS total_orders
FROM orders
GROUP BY status;

-- 9.2 Find the top five customers by completed-order spending
SELECT c.customer_name,
       SUM(oi.quantity * p.price) AS total_spent
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
JOIN products p
    ON oi.product_id = p.product_id
WHERE o.status = 'Completed'
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spent DESC
LIMIT 5;

-- 10. CREATE A VIEW FOR CATEGORY-LEVEL SALES ANALYSIS
CREATE OR REPLACE VIEW sales_analysis AS
SELECT p.category,
       SUM(oi.quantity) AS units_sold,
       SUM(oi.quantity * p.price) AS revenue
FROM products p
JOIN order_items oi
    ON p.product_id = oi.product_id
JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.status = 'Completed'
GROUP BY p.category;

-- Display the view
SELECT * FROM sales_analysis;

-- 11. CREATE INDEXES ONLY IF THEY DO NOT ALREADY EXIST
SET @idx_exists = (
    SELECT COUNT(*)
    FROM information_schema.statistics
    WHERE table_schema = DATABASE()
      AND table_name = 'orders'
      AND index_name = 'idx_orders_customer'
);

SET @sql = IF(
    @idx_exists = 0,
    'CREATE INDEX idx_orders_customer ON orders(customer_id)',
    'SELECT ''Index idx_orders_customer already exists'' AS index_status'
);
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

SET @idx_exists = (
    SELECT COUNT(*)
    FROM information_schema.statistics
    WHERE table_schema = DATABASE()
      AND table_name = 'order_items'
      AND index_name = 'idx_orderitems_product'
);

SET @sql = IF(
    @idx_exists = 0,
    'CREATE INDEX idx_orderitems_product ON order_items(product_id)',
    'SELECT ''Index idx_orderitems_product already exists'' AS index_status'
);
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- 12. CHECK QUERY EXECUTION PLAN
EXPLAIN
SELECT *
FROM orders
WHERE customer_id = 1;

-- 13. FINAL VERIFICATION
SHOW TABLES;
SELECT * FROM sales_analysis;

-- Expected total completed-order revenue for this sample dataset: 185900.00
-- End of Task 3 SQL script.
