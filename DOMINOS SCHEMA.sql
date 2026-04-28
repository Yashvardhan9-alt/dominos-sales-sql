-- 🍕 DOMINO'S SALES ANALYSIS - SCHEMA.SQL
-- Portfolio Project by Yash

-- Step 1: Create the Database
CREATE DATABASE IF NOT EXISTS dominos_sales;
USE dominos_sales;

-- TABLE 1: customers
-- Stores customer personal information

CREATE TABLE customers (
    custid        INT PRIMARY KEY,
    first_name    VARCHAR(50) NOT NULL,
    last_name     VARCHAR(50) NOT NULL,
    email         VARCHAR(100),
    phone         VARCHAR(15),
    address       VARCHAR(150),
    city          VARCHAR(50),
    state         VARCHAR(10),
    postal_code   VARCHAR(10)
);

-- TABLE 2: pizza_types
-- Stores pizza categories and ingredients

CREATE TABLE pizza_types (
    pizza_type_id  VARCHAR(50) PRIMARY KEY,
    name           VARCHAR(100) NOT NULL,
    category       VARCHAR(50),
    ingredients    TEXT
);


-- TABLE 3: pizzas
-- Stores each pizza variant (size + price)

CREATE TABLE pizzas (
    pizza_id       VARCHAR(50) PRIMARY KEY,
    pizza_type_id  VARCHAR(50) NOT NULL,
    size           CHAR(3),        -- S, M, L, XL, XXL
    price          DECIMAL(6,2),
    FOREIGN KEY (pizza_type_id) REFERENCES pizza_types(pizza_type_id)
);

-- TABLE 4: orders
-- Stores each customer order with date & time

CREATE TABLE orders (
    order_id    INT PRIMARY KEY,
    order_date  DATE NOT NULL,
    order_time  TIME NOT NULL,
    custid      INT,
    status      VARCHAR(20),       -- Delivered / Success
    FOREIGN KEY (custid) REFERENCES customers(custid)
);

-- TABLE 5: order_details
-- Stores which pizzas were in each order

CREATE TABLE order_details (
    order_details_id  INT PRIMARY KEY,
    order_id          INT NOT NULL,
    pizza_id          VARCHAR(50) NOT NULL,
    quantity          INT NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (pizza_id) REFERENCES pizzas(pizza_id)
);

-- END OF SCHEMA

SELECT COUNT(*) FROM customers;       -- should be 10
SELECT COUNT(*) FROM pizza_types;     -- should be 32
SELECT COUNT(*) FROM pizzas;          -- should be 96
SELECT COUNT(*) FROM orders;          -- should be 21350
SELECT COUNT(*) FROM order_details;   -- should be 48620
