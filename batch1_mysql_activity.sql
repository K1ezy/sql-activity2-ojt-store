-- OJT Batch 1: MySQL Store Database Activity
-- File Name: batch1_mysql_activity.sql
-- ============================================================================
-- STEP 1-2: DATABASE SETUP

CREATE DATABASE IF NOT EXISTS ojt_store;
USE ojt_store;

SELECT DATABASE();

-- ----------------------------------------------------------------------------
-- STEP 3-6: TABLE CREATION


-- Step 3: Customers Table
CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DESCRIBE customers;

-- Step 4: Products Table
CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    category VARCHAR(100) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    stock INT NOT NULL DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CHECK (price >= 0),
    CHECK (stock >= 0)
);

DESCRIBE products;

-- Step 5: Orders Table
CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    status VARCHAR(50) DEFAULT 'Pending',
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

DESCRIBE orders;

-- Step 6: Order Items Table
CREATE TABLE order_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id),
    CHECK (quantity > 0),
    CHECK (unit_price >= 0)
);

DESCRIBE order_items;

-- ----------------------------------------------------------------------------
-- STEP 7-10: SAMPLE DATA INSERTION


-- Step 7: Insert Customers
INSERT INTO customers (first_name, last_name, email)
VALUES
    ('Juan', 'Dela Cruz', 'juan@example.com'),
    ('Maria', 'Santos', 'maria@example.com'),
    ('Pedro', 'Reyes', 'pedro@example.com'),
    ('Ana', 'Garcia', 'ana@example.com'),
    ('Carlo', 'Mendoza', 'carlo@example.com');

SELECT * FROM customers;

-- Step 8: Insert Products
INSERT INTO products (name, category, price, stock)
VALUES
    ('Laptop', 'Electronics', 35000.00, 10),
    ('Keyboard', 'Electronics', 1200.00, 25),
    ('Mouse', 'Electronics', 700.00, 30),
    ('Monitor', 'Electronics', 8500.00, 8),
    ('Office Chair', 'Furniture', 4500.00, 12),
    ('Desk', 'Furniture', 6500.00, 5),
    ('Notebook', 'School Supplies', 50.00, 100),
    ('Ballpen', 'School Supplies', 15.00, 200),
    ('USB Cable', 'Accessories', 250.00, 40),
    ('Headphones', 'Accessories', 1800.00, 15);

SELECT * FROM products;

-- Step 9: Insert Orders
INSERT INTO orders (customer_id, status)
VALUES
    (1, 'Completed'),
    (2, 'Pending'),
    (1, 'Completed'),
    (3, 'Pending'),
    (4, 'Cancelled');

SELECT * FROM orders;

-- Step 10: Insert Order Items
INSERT INTO order_items (order_id, product_id, quantity, unit_price)
VALUES
    (1, 1, 1, 35000.00),
    (1, 2, 1, 1200.00),
    (2, 3, 2, 700.00),
    (2, 9, 1, 250.00),
    (3, 4, 1, 8500.00),
    (3, 10, 1, 1800.00),
    (4, 5, 2, 4500.00),
    (4, 6, 1, 6500.00),
    (5, 7, 5, 50.00),
    (5, 8, 10, 15.00);

SELECT * FROM order_items;

-- ----------------------------------------------------------------------------
-- STEP 11-14: CRUD EXERCISES


-- Step 11: Create Records
INSERT INTO customers (first_name, last_name, email)
VALUES ('Mark', 'Flores', 'mark@example.com');

INSERT INTO products (name, category, price, stock)
VALUES ('Webcam', 'Electronics', 2200.00, 10);

-- Step 12: Read Records
SELECT * FROM products;
SELECT * FROM products WHERE id = 1;
SELECT * FROM products WHERE stock < 10;
SELECT * FROM products WHERE price > 500;
SELECT * FROM products WHERE category = 'Electronics';
SELECT * FROM products WHERE name LIKE '%phone%';
SELECT * FROM products ORDER BY price ASC;

-- Step 13: Update Records
UPDATE products SET price = 1500.00 WHERE id = 2;
UPDATE products SET stock = stock + 10 WHERE id = 2;
UPDATE products SET stock = stock - 2 WHERE id = 2;
UPDATE orders SET status = 'Completed' WHERE id = 2;

SELECT * FROM products WHERE id = 2;
SELECT * FROM orders WHERE id = 2;

-- Step 14: Delete Records
DELETE FROM customers WHERE id = 6;
DELETE FROM products WHERE id = 11;

-- ----------------------------------------------------------------------------
-- STEP 16-26: JOIN EXERCISES

-- Step 16: Join Orders and Customers
SELECT 
    orders.id AS order_id,
    customers.first_name,
    customers.last_name,
    orders.status,
    orders.order_date
FROM orders
INNER JOIN customers ON orders.customer_id = customers.id;

-- Step 17: Use Table Aliases
SELECT 
    o.id AS order_id,
    c.first_name,
    c.last_name,
    o.status,
    o.order_date
FROM orders AS o
INNER JOIN customers AS c ON o.customer_id = c.id;

-- Step 18: Join Order Items and Products
SELECT 
    oi.id AS order_item_id,
    oi.order_id,
    p.name AS product_name,
    oi.quantity,
    oi.unit_price
FROM order_items AS oi
INNER JOIN products AS p ON oi.product_id = p.id;

-- Step 19: Join Four Related Tables
SELECT 
    o.id AS order_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    p.name AS product_name,
    oi.quantity,
    oi.unit_price
FROM orders AS o
INNER JOIN customers AS c ON o.customer_id = c.id
INNER JOIN order_items AS oi ON o.id = oi.order_id
INNER JOIN products AS p ON oi.product_id = p.id;

-- Step 20: Calculate the Subtotal
SELECT 
    o.id AS order_id,
    p.name AS product_name,
    oi.quantity,
    oi.unit_price,
    (oi.quantity * oi.unit_price) AS subtotal
FROM orders AS o
INNER JOIN order_items AS oi ON o.id = oi.order_id
INNER JOIN products AS p ON oi.product_id = p.id;

-- Step 21: Create a Complete Order Summary
SELECT 
    o.id AS order_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    p.name AS product_name,
    oi.quantity,
    oi.unit_price,
    (oi.quantity * oi.unit_price) AS subtotal,
    o.status,
    o.order_date
FROM orders AS o
INNER JOIN customers AS c ON o.customer_id = c.id
INNER JOIN order_items AS oi ON o.id = oi.order_id
INNER JOIN products AS p ON oi.product_id = p.id
ORDER BY o.id;

-- Step 22: Display One Customer's Orders
SELECT 
    o.id AS order_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    o.status,
    o.order_date
FROM customers AS c
INNER JOIN orders AS o ON c.id = o.customer_id
WHERE c.id = 1;

-- Step 23: Display Products in One Order
SELECT 
    o.id AS order_id,
    p.name AS product_name,
    oi.quantity,
    oi.unit_price,
    (oi.quantity * oi.unit_price) AS subtotal
FROM orders AS o
INNER JOIN order_items AS oi ON o.id = oi.order_id
INNER JOIN products AS p ON oi.product_id = p.id
WHERE o.id = 1;

-- Step 24: Use LEFT JOIN
SELECT 
    c.id AS customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    o.id AS order_id,
    o.status
FROM customers AS c
LEFT JOIN orders AS o ON c.id = o.customer_id;

-- Step 25: Find Customers Without Orders
SELECT 
    c.id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name
FROM customers AS c
LEFT JOIN orders AS o ON c.id = o.customer_id
WHERE o.id IS NULL;

-- Step 26: Find Products That Were Never Ordered
SELECT 
    p.id,
    p.name
FROM products AS p
LEFT JOIN order_items AS oi ON p.id = oi.product_id
WHERE oi.id IS NULL;

-- ----------------------------------------------------------------------------
-- STEP 27-32: AGGREGATE EXERCISES


-- Step 27: Count Records
SELECT COUNT(*) AS total_customers FROM customers;
SELECT COUNT(*) AS total_products FROM products;
SELECT COUNT(*) AS total_orders FROM orders;

-- Step 28: Calculate Product Statistics
SELECT AVG(price) AS average_price FROM products;
SELECT MAX(price) AS highest_price FROM products;
SELECT MIN(price) AS lowest_price FROM products;

-- Step 29: Calculate the Total of Each Order
SELECT 
    o.id AS order_id,
    SUM(oi.quantity * oi.unit_price) AS order_total
FROM orders AS o
INNER JOIN order_items AS oi ON o.id = oi.order_id
GROUP BY o.id;

-- Step 30: Calculate Customer Spending
SELECT 
    c.id AS customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    SUM(oi.quantity * oi.unit_price) AS total_spent
FROM customers AS c
INNER JOIN orders AS o ON c.id = o.customer_id
INNER JOIN order_items AS oi ON o.id = oi.order_id
GROUP BY c.id, c.first_name, c.last_name;

-- Step 31: Count Orders Per Customer
SELECT 
    c.id AS customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    COUNT(o.id) AS total_orders
FROM customers AS c
LEFT JOIN orders AS o ON c.id = o.customer_id
GROUP BY c.id, c.first_name, c.last_name;

-- Step 32: Calculate Total Quantity Sold Per Product
SELECT 
    p.id AS product_id,
    p.name AS product_name,
    SUM(oi.quantity) AS total_quantity_sold
FROM products AS p
INNER JOIN order_items AS oi ON p.id = oi.product_id
GROUP BY p.id, p.name;

-- ----------------------------------------------------------------------------
-- INDEPENDENT TASK ANSWERS

-- 1. Display completed orders with the customer name.
SELECT 
    o.id AS order_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    o.status,
    o.order_date
FROM orders AS o
INNER JOIN customers AS c ON o.customer_id = c.id
WHERE o.status = 'Completed';

-- 2. Display all Electronics products that have been ordered.
SELECT DISTINCT 
    p.id AS product_id,
    p.name AS product_name,
    p.category
FROM products AS p
INNER JOIN order_items AS oi ON p.id = oi.product_id
WHERE p.category = 'Electronics';

-- 3. Display customers who have spent more than PHP 5,000.
SELECT 
    c.id AS customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    SUM(oi.quantity * oi.unit_price) AS total_spent
FROM customers AS c
INNER JOIN orders AS o ON c.id = o.customer_id
INNER JOIN order_items AS oi ON o.id = oi.order_id
GROUP BY c.id, c.first_name, c.last_name
HAVING total_spent > 5000.00;

-- 4. Display orders with a total value greater than PHP 10,000.
SELECT 
    o.id AS order_id,
    SUM(oi.quantity * oi.unit_price) AS total_value
FROM orders AS o
INNER JOIN order_items AS oi ON o.id = oi.order_id
GROUP BY o.id
HAVING total_value > 10000.00;

-- 5. Display the three most expensive products.
SELECT 
    id,
    name,
    category,
    price
FROM products
ORDER BY price DESC
LIMIT 3;

-- 6. Display the product with the highest total quantity sold.
SELECT 
    p.id AS product_id,
    p.name AS product_name,
    SUM(oi.quantity) AS total_quantity_sold
FROM products AS p
INNER JOIN order_items AS oi ON p.id = oi.product_id
GROUP BY p.id, p.name
ORDER BY total_quantity_sold DESC
LIMIT 1;

-- 7. Display customers who have never made an order.
SELECT 
    c.id AS customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name
FROM customers AS c
LEFT JOIN orders AS o ON c.id = o.customer_id
WHERE o.id IS NULL;

-- 8. Display products that have never been ordered.
SELECT 
    p.id AS product_id,
    p.name AS product_name
FROM products AS p
LEFT JOIN order_items AS oi ON p.id = oi.product_id
WHERE oi.id IS NULL;

-- 9. Display the total sales for completed orders only.
SELECT 
    SUM(oi.quantity * oi.unit_price) AS total_completed_sales
FROM orders AS o
INNER JOIN order_items AS oi ON o.id = oi.order_id
WHERE o.status = 'Completed';

-- 10. Display the number of distinct products included in each order.
SELECT 
    order_id,
    COUNT(DISTINCT product_id) AS distinct_products_count
FROM order_items
GROUP BY order_id;


-- END OF FILE