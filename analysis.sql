-- ============================================================
-- Retail Sales Analysis — Superstore
-- Database: superstore.db (SQLite) | Table: orders (9,994 rows, 2014-2017)
-- Each query below answers one business question.
-- ============================================================


-- Q1. How are yearly sales and profit trending?
SELECT
    strftime('%Y', order_date) AS year,
    ROUND(SUM(sales), 0)  AS total_sales,
    ROUND(SUM(profit), 0) AS total_profit
FROM orders
GROUP BY year
ORDER BY year;


-- Q2. Which categories and sub-categories drive sales and profit?
SELECT
    category,
    sub_category,
    ROUND(SUM(sales), 0)  AS total_sales,
    ROUND(SUM(profit), 0) AS total_profit
FROM orders
GROUP BY category, sub_category
ORDER BY total_profit DESC;


-- Q3. Which regions are most profitable, and how healthy are their margins?
SELECT
    region,
    ROUND(SUM(sales), 0)  AS total_sales,
    ROUND(SUM(profit), 0) AS total_profit,
    ROUND(100.0 * SUM(profit) / SUM(sales), 1) AS profit_margin_pct
FROM orders
GROUP BY region
ORDER BY total_profit DESC;


-- Q4. Who are the top 10 customers by sales?
SELECT
    customer_name,
    COUNT(DISTINCT order_id) AS orders,
    ROUND(SUM(sales), 0)     AS total_sales,
    ROUND(SUM(profit), 0)    AS total_profit
FROM orders
GROUP BY customer_name
ORDER BY total_sales DESC
LIMIT 10;


-- Q5. Which products lose money despite selling well? (discount problem)
SELECT
    product_name,
    ROUND(SUM(sales), 0)    AS total_sales,
    ROUND(SUM(profit), 0)   AS total_profit,
    ROUND(AVG(discount), 2) AS avg_discount
FROM orders
GROUP BY product_name
HAVING SUM(profit) < 0
ORDER BY total_sales DESC
LIMIT 10;


-- Q6. RFM snapshot: recency, frequency and monetary value per customer.
--     Recency = days between a customer's last order and the latest date in the data.
SELECT
    customer_name,
    CAST(julianday((SELECT MAX(order_date) FROM orders))
         - julianday(MAX(order_date)) AS INT) AS recency_days,
    COUNT(DISTINCT order_id) AS frequency,
    ROUND(SUM(sales), 0)     AS monetary
FROM orders
GROUP BY customer_name
ORDER BY monetary DESC
LIMIT 15;
