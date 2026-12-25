-- E-Commerce Sales Analysis

-- 1. Total revenue and total orders
SELECT COUNT(*) AS total_orders,
       SUM(amount) AS total_revenue,
       AVG(amount) AS avg_order_value
FROM orders;

-- 2. Monthly revenue trend
SELECT MONTH(order_date) AS month,
       SUM(amount) AS revenue,
       COUNT(*) AS orders
FROM orders
GROUP BY MONTH(order_date)
ORDER BY month;

-- 3. Revenue by category
SELECT category,
       SUM(amount) AS revenue,
       COUNT(*) AS orders
FROM orders
GROUP BY category
ORDER BY revenue DESC;

-- 4. Top 5 products by revenue
SELECT product_name,
       SUM(amount) AS revenue,
       SUM(quantity) AS units_sold
FROM orders
GROUP BY product_name
ORDER BY revenue DESC
LIMIT 5;

-- 5. Revenue by region
SELECT region,
       SUM(amount) AS revenue
FROM orders
GROUP BY region
ORDER BY revenue DESC;

-- 6. Repeat customers
SELECT customer_id,
       COUNT(*) AS total_orders,
       SUM(amount) AS total_spent
FROM orders
GROUP BY customer_id
HAVING COUNT(*) > 1
ORDER BY total_spent DESC;

-- 7. Most used payment method
SELECT payment_method,
       COUNT(*) AS transactions,
       SUM(amount) AS revenue
FROM orders
GROUP BY payment_method
ORDER BY transactions DESC;
