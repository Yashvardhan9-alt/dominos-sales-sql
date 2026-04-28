use dominos_sales;

-- 1. CREATE - Used to create a new table

-- Creating a new table to track pizza offers

CREATE TABLE offers (
    offer_id      INT PRIMARY KEY,
    offer_name    VARCHAR(100),
    discount_pct  DECIMAL(5,2),
    valid_till    DATE
);


-- 2. INSERT - Used to insert data into a table


INSERT INTO offers VALUES (1, 'Weekend Special', 10.00, '2025-12-31');
INSERT INTO offers VALUES (2, 'Student Discount', 15.00, '2025-06-30');
INSERT INTO offers VALUES (3, 'Buy 2 Get 1', 33.00, '2025-03-31');
INSERT INTO offers VALUES (4, 'Festival Offer',  20.00, '2025-10-15');

-- Verify the inserted data
SELECT * FROM offers;

-- 3. ALTER - Used to modify an existing table

-- Adding a new column to the offers table

ALTER TABLE offers 
ADD COLUMN min_order_value DECIMAL(6,2) DEFAULT 0.00;

-- Verify the updated structure
SELECT * FROM offers;

-- 4. UPDATE - Used to modify existing records

-- Updating the discount of 'Weekend Special' from 10% to 12%

UPDATE offers
SET discount_pct = 12.00
WHERE offer_name = 'Weekend Special';

-- Verify the updated record
SELECT * FROM offers WHERE offer_name = 'Weekend Special';

-- 5. DELETE - Used to delete specific records

-- Deleting an expired offer from the table

DELETE FROM offers
WHERE offer_name = 'Buy 2 Get 1';

-- Verify remaining records
SELECT * FROM offers;

-- 6. CONSTRAINTS - Rules applied on columns

-- Creating a staff table with different constraints

CREATE TABLE staff (
    staff_id    INT PRIMARY KEY,               -- PRIMARY KEY constraint
    name        VARCHAR(50) NOT NULL,          -- NOT NULL constraint
    email       VARCHAR(100) UNIQUE,           -- UNIQUE constraint
    salary      DECIMAL(8,2) DEFAULT 15000.00, -- DEFAULT constraint
    store_city  VARCHAR(50)
);

-- Inserting sample staff data
INSERT INTO staff VALUES (1, 'Rahul Sharma', 'rahul@dominos.com', 20000, 'Delhi');
INSERT INTO staff VALUES (2, 'Priya Singh',  'priya@dominos.com', 18000, 'Mumbai');
INSERT INTO staff VALUES (3, 'Amit Verma',   'amit@dominos.com',  22000, 'Pune');

-- Verify the data
SELECT * FROM staff;

-- 7. LIKE - Used for pattern matching

-- Find all pizzas that contain 'Chicken' in their name
SELECT name, category 
FROM pizza_types
WHERE name LIKE '%Chicken%';

-- Find all pizzas whose name starts with 'The'
SELECT name 
FROM pizza_types
WHERE name LIKE 'The%';

-- Find all customers who have a Gmail address
SELECT first_name, last_name, email
FROM customers
WHERE email LIKE '%gmail%';

-- 8. GROUP BY - Used to group rows by a column

-- Total number of pizza types in each category
SELECT 
    category,
    COUNT(*) AS total_pizzas
FROM pizza_types
GROUP BY category;

-- Total orders placed for each pizza size
SELECT 
    p.size,
    COUNT(od.order_details_id) AS total_orders
FROM order_details od
JOIN pizzas p ON od.pizza_id = p.pizza_id
GROUP BY p.size
ORDER BY total_orders DESC;

-- Total number of orders placed each day
SELECT 
    order_date,
    COUNT(order_id) AS orders_per_day
FROM orders
GROUP BY order_date
ORDER BY order_date;

-- 9. HAVING - Used to filter grouped results

-- Categories that have more than 5 pizza types
SELECT 
    category,
    COUNT(*) AS total_pizzas
FROM pizza_types
GROUP BY category
HAVING COUNT(*) > 5;

-- Pizza sizes with total revenue greater than 1,00,000
SELECT 
    p.size,
    ROUND(SUM(od.quantity * p.price), 2) AS total_revenue
FROM order_details od
JOIN pizzas p ON od.pizza_id = p.pizza_id
GROUP BY p.size
HAVING SUM(od.quantity * p.price) > 100000
ORDER BY total_revenue DESC;

-- 10. TRUNCATE - Used to delete all records
--               but keep the table structure

-- TRUNCATE TABLE offers;



