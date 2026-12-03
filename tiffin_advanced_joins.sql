-- Session 9: Advanced Joins (SELF JOIN, CROSS JOIN, Simulated FULL OUTER unmatched rows)

USE tiffin_service_db;

-- Task 1: delivery_partners table and SELF JOIN with LEFT JOIN
DROP TABLE IF EXISTS delivery_partners;
CREATE TABLE delivery_partners (
    partner_id INT PRIMARY KEY,
    partner_name VARCHAR(100) NOT NULL,
    manager_id INT NULL
);

INSERT INTO delivery_partners (partner_id, partner_name, manager_id) VALUES
    (1, 'Rajesh Chauhan', NULL),
    (2, 'Mahesh Solanki', NULL),
    (3, 'Suresh Yadav',   1),
    (4, 'Dinesh Verma',   1),
    (5, 'Nilesh Gohil',   2),
    (6, 'Paresh Rathod',  2),
    (7, 'Kamlesh Patel',  3),
    (8, 'Hitesh Barot',   5);

-- Returns all 8 partners with their manager's name (NULL for the 2 top managers)
SELECT
    p.partner_name,
    m.partner_name AS manager_name
FROM delivery_partners p
LEFT JOIN delivery_partners m
    ON p.manager_id = m.partner_id
ORDER BY p.partner_id;

-- Task 2: meal_types and delivery_slots with CROSS JOIN (no ON clause)
DROP TABLE IF EXISTS meal_types;
CREATE TABLE meal_types (
    meal_type_id INT PRIMARY KEY,
    meal_type VARCHAR(30) NOT NULL
);

DROP TABLE IF EXISTS delivery_slots;
CREATE TABLE delivery_slots (
    slot_id INT PRIMARY KEY,
    slot_name VARCHAR(30) NOT NULL
);

INSERT INTO meal_types (meal_type_id, meal_type) VALUES
    (1, 'Veg'),
    (2, 'Jain'),
    (3, 'Diet');

INSERT INTO delivery_slots (slot_id, slot_name) VALUES
    (1, 'Lunch'),
    (2, 'Dinner');

-- 6-row Cartesian menu grid
SELECT m.meal_type, s.slot_name
FROM meal_types m
CROSS JOIN delivery_slots s
ORDER BY m.meal_type_id, s.slot_id;

-- Task 3: customer_feedback (no foreign key) with 2 unmatched customer_ids
DROP TABLE IF EXISTS customer_feedback;
CREATE TABLE customer_feedback (
    feedback_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    rating INT NOT NULL
);

INSERT INTO customer_feedback (feedback_id, customer_id, rating) VALUES
    (1, 1,   5),
    (2, 2,   4),
    (3, 3,   5),
    (4, 4,   3),
    (5, 5,   4),
    (6, 6,   2),
    (7, 99,  5),
    (8, 100, 1);

-- Left unmatched rows: customers with no matching feedback (customers 7 and 8)
SELECT c.customer_id, c.customer_name, c.area, f.feedback_id, f.rating
FROM customers c
LEFT JOIN customer_feedback f
    ON c.customer_id = f.customer_id
WHERE f.feedback_id IS NULL;

-- Right unmatched rows: feedback rows whose customer_id is missing from customers (IDs 99 and 100)
SELECT c.customer_id AS matched_customer_id, c.customer_name, f.feedback_id, f.customer_id AS feedback_customer_id, f.rating
FROM customers c
RIGHT JOIN customer_feedback f
    ON c.customer_id = f.customer_id
WHERE c.customer_id IS NULL;
