/*
Project: Riyadh Retail Sales Analysis
Author: [Your Name]
Tools: MySQL
*/

-- 1. Create Database and Table
CREATE DATABASE IF NOT EXISTS riyadh_retail;
USE riyadh_retail;

CREATE TABLE sales (
    order_id INT PRIMARY KEY,
    order_date DATE,
    district VARCHAR(50),
    category VARCHAR(50),
    amount_sar DECIMAL(10, 2),
    payment_method VARCHAR(20)
);

-- 2. Insert Sample Riyadh Sales Data
INSERT INTO sales VALUES
(101, '2026-11-01', 'Al Olaya', 'Electronics', 2500.00, 'Mada'),
(102, '2026-11-02', 'Al Malqa', 'Fashion', 450.00, 'Apple Pay'),
(103, '2026-11-03', 'Al Olaya', 'Electronics', 3200.00, 'Credit Card'),
(104, '2026-11-04', 'Al Nakheel', 'Home', 850.00, 'Mada'),
(105, '2026-11-05', 'Al Malqa', 'Electronics', 1800.00, 'Tabby'),
(106, '2026-11-06', 'Al Yasmin', 'Fashion', 620.00, 'Apple Pay'),
(107, '2026-11-07', 'Al Olaya', 'Home', 1200.00, 'Mada'),
(108, '2026-11-08', 'Al Malqa', 'Electronics', 4100.00, 'Credit Card');

-- 3. Business Question 1: Which Riyadh district generates the most revenue?
SELECT 
    district, 
    SUM(amount_sar) AS total_revenue, 
    COUNT(order_id) AS total_orders
FROM sales
GROUP BY district
ORDER BY total_revenue DESC;

-- 4. Business Question 2: Which product category has the highest sales and average order value?
SELECT 
    category, 
    SUM(amount_sar) AS category_sales, 
    ROUND(AVG(amount_sar), 2) AS avg_order_value
FROM sales
GROUP BY category
ORDER BY category_sales DESC;

-- 5. Business Question 3: What are the most popular payment methods?
SELECT 
    payment_method, 
    COUNT(*) AS usage_count, 
    SUM(amount_sar) AS total_processed
FROM sales
GROUP BY payment_method
ORDER BY usage_count DESC;
