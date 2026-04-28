use dominos_sales;

-- Q1. What is the total number of orders placed?

SELECT 
    COUNT(order_id) AS total_quantity
FROM
    order_details;
    
-- Q2. What is the total revenue generated?

SELECT 
    SUM(od.quantity * p.price) AS total_revenue
FROM
    order_details od
        JOIN
    pizzas p ON od.pizza_id =p.pizza_id;
    
-- Q3 — Average Order Value 

SELECT 
    SUM(od.quantity * p.price) / COUNT(DISTINCT od.order_id) AS avg_value
FROM
    order_details od
        JOIN
    pizzas p ON od.pizza_id = p.pizza_id
    
-- Q4 — Top 5 Best Selling Pizzas

select pt.name, sum(od.quantity) as total_quantity
from order_details od join pizzas p on od.pizza_id = p.pizza_id
join pizza_types pt on p.pizza_type_id =  pt.pizza_type_id
group by pt.name 
order by total_quantity desc 
limit 5;
