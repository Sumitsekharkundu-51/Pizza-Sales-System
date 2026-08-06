/*=========================================================
                    BASIC QUERIES
=========================================================*/

-- Q1. Retrieve the total number of orders placed.

SELECT COUNT(order_id) AS total_orders
FROM orders;


-- Q2. Calculate the total revenue generated from pizza sales.

SELECT SUM(od.quantity * p.price) AS total_revenue
FROM order_details AS od
JOIN pizzas AS p
ON od.pizza_id = p.pizza_id;


-- Q3. Calculate the total revenue generated from pizza sales (rounded to 2 decimal places).

SELECT ROUND(SUM(od.quantity * p.price), 2) AS total_revenue
FROM order_details AS od
JOIN pizzas AS p
ON od.pizza_id = p.pizza_id;


-- Q4. Identify the highest-priced pizza.

SELECT pt.name AS pizza_name,
       p.price
FROM pizza_types AS pt
JOIN pizzas AS p
ON pt.pizza_type_id = p.pizza_type_id
ORDER BY p.price DESC
LIMIT 1;


-- Q5. Identify the most common pizza size ordered.

SELECT p.size AS pizza_size,
       COUNT(od.order_details_id) AS orders_count
FROM pizzas AS p
JOIN order_details AS od
ON p.pizza_id = od.pizza_id
GROUP BY p.size
ORDER BY orders_count DESC
LIMIT 1;


-- Q6. List the top 5 most ordered pizza types along with their quantities.

SELECT pt.name AS pizza_name,
       SUM(od.quantity) AS total_quantity
FROM pizza_types AS pt
JOIN pizzas AS p
ON pt.pizza_type_id = p.pizza_type_id
JOIN order_details AS od
ON p.pizza_id = od.pizza_id
GROUP BY pt.name
ORDER BY total_quantity DESC
LIMIT 5;
