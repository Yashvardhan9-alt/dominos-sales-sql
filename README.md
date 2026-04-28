# dominos-sales-sql
🍕 Domino's Pizza Sales Analysis using MySQL

# 🍕 Domino's Pizza Sales Analysis — SQL Portfolio Project

![MySQL](https://img.shields.io/badge/MySQL-8.0-blue?style=for-the-badge&logo=mysql)
![Status](https://img.shields.io/badge/Status-Completed-green?style=for-the-badge)
![Level](https://img.shields.io/badge/Level-Beginner--Intermediate-orange?style=for-the-badge)

---

## 📌 Project Overview

This project performs an end-to-end **Sales Analysis of Domino's Pizza** using **MySQL**.  
The goal is to extract meaningful business insights from real-world style data using structured SQL queries.

This project covers everything from basic DDL/DML operations to advanced analytical queries using **JOINs, Subqueries, Window Functions, and Aggregations**.

---

## 🎯 Business Questions Answered

| # | Business Question |
|---|---|
| 1 | What is the total number of orders placed? |
| 2 | What is the total revenue generated? |
| 3 | What is the average order value? |
| 4 | Which pizza size is ordered the most? |
| 5 | What are the Top 5 best selling pizzas? |
| 6 | What is the revenue contribution of each pizza category? |
| 7 | Which hours of the day get the most orders? |
| 8 | What is the busiest time slot of the day? |
| 9 | What is the monthly revenue trend? |
| 10 | What is the average number of pizzas ordered per day? |
| 11 | Which pizza size generates the most revenue? |
| 12 | What are the Top 3 pizzas by revenue in each category? |
| 13 | What is the cumulative revenue over time? |
| 14 | Which day of the week gets the most orders? |
| 15 | Who are the Top 5 customers by total spending? |

---

## 🗂️ Dataset Details

| Table | Rows | Description |
|---|---|---|
| `customers` | 10 | Customer personal information |
| `pizza_types` | 32 | Pizza names, categories & ingredients |
| `pizzas` | 96 | Pizza variants with size and price |
| `orders` | 21,350 | Orders with date, time & status |
| `order_details` | 48,620 | Pizza items inside each order |

---

## 🔗 Database Schema

```
customers
    └── custid (PK)

pizza_types
    └── pizza_type_id (PK)

pizzas
    └── pizza_id (PK)
    └── pizza_type_id (FK → pizza_types)

orders
    └── order_id (PK)
    └── custid (FK → customers)

order_details
    └── order_details_id (PK)
    └── order_id (FK → orders)
    └── pizza_id (FK → pizzas)
```

---

## 📁 Project Structure

```
dominos-sales-sql/
│
├── DOMINOS_SCHEMA.sql            → Database & table creation
├── BASIC_QUERIES.sql             → DDL/DML, LIKE, GROUP BY, HAVING
├── INTERMEDIATE_QUERIES.sql      → JOINs, Subqueries, Aggregations
├── dominos_portfolio_queries.sql → 15 Business Analysis Queries
└── README.md                     → Project documentation
```

---

## 🛠️ SQL Concepts Used

**Basic**
- CREATE, INSERT, UPDATE, DELETE, TRUNCATE, ALTER
- WHERE, AND, OR, NOT, BETWEEN, IN, LIKE
- ORDER BY, LIMIT, DISTINCT
- GROUP BY, HAVING

**Intermediate**
- INNER JOIN, LEFT JOIN
- Multiple JOINs across 4-5 tables
- Subqueries
- Aggregate Functions — SUM, COUNT, AVG, ROUND

**Advanced**
- Window Functions — RANK(), SUM() OVER()
- CASE WHEN statements
- Date Functions — MONTH(), MONTHNAME(), HOUR(), DAYNAME()

---

## 💡 Key Insights

- 📦 **21,350+ orders** were analyzed across the full year
- 💰 **Total revenue** crossed **$8,17,000+**
- 🍕 **Large size** pizzas are the most ordered
- 🕐 **Peak ordering hours** are between **12 PM – 2 PM**
- 📅 **July** recorded the highest monthly revenue
- 🏆 **Classic category** contributes the most to total revenue

---

## ⚙️ Tools Used

- **MySQL 8.0** — Database & Query execution
- **MySQL Workbench** — SQL Editor & visualization

---

## 👨‍💻 Author

**Yash**  
MCA Student | Aspiring Data Analyst  
Skilled in SQL • Excel • Python

---

*⭐ If you found this project helpful, please give it a star on GitHub!*
