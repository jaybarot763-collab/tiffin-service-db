-- Session 8: JOINS (INNER, LEFT, RIGHT)
-- Database: tiffin_service_db

DROP DATABASE IF EXISTS tiffin_service_db;
CREATE DATABASE tiffin_service_db;
USE tiffin_service_db;

-- Task 1: Create customers and orders tables
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    area VARCHAR(60) NOT NULL,
    plan_type VARCHAR(30) NOT NULL
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    meal_type VARCHAR(30) NOT NULL,
    amount_inr DECIMAL(8, 2) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- Insert 8 fictional customers (customers 7 and 8 will have no orders)
INSERT INTO customers (customer_id, customer_name, area, plan_type) VALUES
    (1, 'Rohan Mehta',   'Navrangpura', 'Monthly'),
    (2, 'Sneha Patel',   'Satellite',   'Monthly'),
    (3, 'Karan Shah',    'Vastrapur',   'Weekly'),
    (4, 'Pooja Desai',   'Bopal',       'Monthly'),
    (5, 'Amit Joshi',    'Prahladnagar','Weekly'),
    (6, 'Neha Kulkarni', 'Bodakdev',    'Trial'),
    (7, 'Vivek Parmar',  'Maninagar',   'Trial'),
    (8, 'Isha Trivedi',  'Thaltej',     'Weekly');

-- Insert 20 orders placed by only 6 customers (IDs 1-6), amounts from 60 to 180
INSERT INTO orders (order_id, customer_id, order_date, meal_type, amount_inr) VALUES
    (101, 1, '2026-10-01', 'Lunch',  120.00),
    (102, 2, '2026-10-01', 'Lunch',  150.00),
    (103, 3, '2026-10-01', 'Dinner',  90.00),
    (104, 1, '2026-10-02', 'Dinner', 110.00),
    (105, 4, '2026-10-02', 'Lunch',  180.00),
    (106, 5, '2026-10-02', 'Breakfast', 60.00),
    (107, 2, '2026-10-03', 'Dinner', 140.00),
    (108, 6, '2026-10-03', 'Lunch',  100.00),
    (109, 3, '2026-10-03', 'Lunch',  130.00),
    (110, 4, '2026-10-04', 'Dinner', 160.00),
    (111, 1, '2026-10-04', 'Lunch',  120.00),
    (112, 5, '2026-10-04', 'Dinner',  95.00),
    (113, 2, '2026-10-05', 'Lunch',  150.00),
    (114, 6, '2026-10-05', 'Dinner',  85.00),
    (115, 3, '2026-10-05', 'Breakfast', 70.00),
    (116, 4, '2026-10-06', 'Lunch',  175.00),
    (117, 1, '2026-10-06', 'Dinner', 115.00),
    (118, 5, '2026-10-06', 'Lunch',  125.00),
    (119, 2, '2026-10-07', 'Breakfast', 65.00),
    (120, 4, '2026-10-07', 'Lunch',  180.00);

-- Task 2: INNER JOIN returning all 20 orders with customer details (aliases c and o)
SELECT c.customer_name, c.area, o.order_date, o.meal_type, o.amount_inr
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
ORDER BY o.order_id;

-- Task 3: LEFT JOIN returning customers who have never placed an order (expected: 2 rows)
SELECT c.customer_name, c.area
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

-- Task 4: RIGHT JOIN returning the same 2 never-ordered customers (orders left, customers right)
SELECT c.customer_name, c.area
FROM orders o
RIGHT JOIN customers c
    ON o.customer_id = c.customer_id
WHERE o.order_id IS NULL;
