CREATE DATABASE IF NOT EXISTS sales_analytics;

USE sales_analytics;

CREATE TABLE Orders (
    order_id        VARCHAR(20),
    order_date      DATE,
    ship_date       DATE,
    ship_mode       VARCHAR(20),
    customer_name   VARCHAR(50),
    segment         VARCHAR(20),
    state           VARCHAR(50),
    country         VARCHAR(50),
    market          VARCHAR(10),
    region          VARCHAR(20),
    product_id      VARCHAR(20),
    category        VARCHAR(20),
    sub_category    VARCHAR(20),
    product_name    VARCHAR(200),
    sales           INT,
    quantity        INT,
    discount        DECIMAL(4,2),
    profit          DECIMAL(12,4),
    shipping_cost   DECIMAL(10,2),
    order_priority  VARCHAR(10),
    year            INT,
    sales_imputed   TINYINT,
    profit_imputed  TINYINT
);

SELECT COUNT(*) FROM orders;

-- 1. Top 10 profitable products
SELECT product_name, SUM(profit) AS total_profit
FROM orders
GROUP BY product_name
ORDER BY total_profit DESC
LIMIT 10;

-- 2. Top 10 customers by sales
SELECT customer_name, SUM(sales) AS total_sales
FROM orders
GROUP BY customer_name
ORDER BY total_sales DESC
LIMIT 10;

-- 3. Region-wise total sales
SELECT region, SUM(sales) AS total_sales
FROM orders
GROUP BY region
ORDER BY total_sales DESC;

-- 4. Category-wise average profit
SELECT category, ROUND(AVG(profit), 2) AS avg_profit
FROM orders
GROUP BY category
ORDER BY avg_profit DESC;

-- 5. Highest discount category
SELECT category, ROUND(AVG(discount) * 100, 2) AS avg_discount_pct
FROM orders
GROUP BY category
ORDER BY avg_discount_pct DESC
LIMIT 1;

-- 6. Orders with negative profit
SELECT order_id, product_name, sales, discount, profit
FROM orders
WHERE profit < 0
ORDER BY profit ASC;

-- 7. Monthly sales trend
SELECT DATE_FORMAT(order_date, '%Y-%m') AS month,
       SUM(sales) AS total_sales
FROM orders
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
ORDER BY DATE_FORMAT(order_date, '%Y-%m');

-- 8. Market-wise revenue
SELECT market, SUM(sales) AS revenue
FROM orders
GROUP BY market
ORDER BY revenue DESC;

-- 9. Top-performing sub-categories
SELECT sub_category,
       SUM(sales) AS total_sales,
       SUM(profit) AS total_profit
FROM orders
GROUP BY sub_category
ORDER BY total_profit DESC
LIMIT 10;

-- 10. Ship mode usage
SELECT ship_mode,
       COUNT(*) AS order_lines,
       ROUND(COUNT(*) * 100 / (SELECT COUNT(*) FROM orders), 1) AS pct
FROM orders
GROUP BY ship_mode
ORDER BY order_lines DESC;