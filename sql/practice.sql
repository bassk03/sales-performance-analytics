-- Sales Performance Analytics
-- Author: Basaam Kheiri
-- Purpose: Practice basic sales analysis queries
-- Example schema: queries require a compatible dataset

-- Query 1: View sales records
SELECT *
FROM sales;

-- Query 2: Calculate total revenue
SELECT SUM(revenue) AS total_revenue
FROM sales;

-- Query 3: Calculate total orders
SELECT COUNT(DISTINCT order_id) AS total_orders
FROM sales;

-- Query 4: Revenue by region
SELECT region,
       SUM(revenue) AS total_revenue
FROM sales
GROUP BY region
ORDER BY total_revenue DESC;

-- Query 5: Revenue by product
SELECT product_name,
       SUM(revenue) AS total_revenue
FROM sales
GROUP BY product_name
ORDER BY total_revenue DESC;
