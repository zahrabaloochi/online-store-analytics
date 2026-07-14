/*
==========================================================
Project     : Online Store Analytics
Phase       : 04 - Business Analysis
Database    : PostgreSQL
Author      : Zahra

Description:
Business KPIs and Executive Analysis
==========================================================
*/
-- ======================================================
-- Section 1 : Executive KPIs
-- ======================================================
-- ======================================================
-- Query 01 : Total Revenue
-- ======================================================
-- Business Question:
-- What is the total revenue generated?

SELECT
    ROUND(SUM(pay.payment_value)::numeric,2) AS total_revenue
FROM olist_order_payments_dataset AS pay;
-- ======================================================
-- Query 02 : Total Orders
-- ======================================================
-- Business Question:
-- How many orders have been placed?

SELECT
    COUNT(*) AS total_orders
FROM olist_orders_dataset AS o;
-- ======================================================
-- Query 03 : Total Customers
-- ======================================================
-- Business Question:
-- How many unique customers are registered?

SELECT
    COUNT(DISTINCT c.customer_unique_id) AS total_customers
FROM olist_customers_dataset AS c;
-- ======================================================
-- Query 04 : Average Order Value
-- ======================================================
-- Business Question:
-- What is the average order value?

SELECT
    ROUND(AVG(pay.payment_value)::numeric,2) AS average_order_value
FROM olist_order_payments_dataset AS pay;
-- ======================================================
-- Query 05 : Average Customer Review Score
-- ======================================================
-- Business Question:
-- What is the average customer review score?

SELECT
    ROUND(AVG(r.review_score)::numeric,2) AS average_review_score
FROM olist_order_reviews_dataset AS r;
-- ======================================================
-- Section 2 : Customer Analysis
-- ======================================================
-- ======================================================
-- Query 06 : Top Customers by Total Spending
-- ======================================================
-- Business Question:
-- Which customers have spent the most money?

SELECT
    c.customer_unique_id,
    ROUND(SUM(pay.payment_value)::numeric,2) AS total_spent
FROM olist_customers_dataset AS c
INNER JOIN olist_orders_dataset AS o
    ON c.customer_id = o.customer_id
INNER JOIN olist_order_payments_dataset AS pay
    ON o.order_id = pay.order_id
GROUP BY c.customer_unique_id
ORDER BY total_spent DESC
LIMIT 10;
-- ======================================================
-- Query 07 : Customers with the Highest Number of Orders
-- ======================================================
-- Business Question:
-- Which customers placed the highest number of orders?

SELECT
    c.customer_unique_id,
    COUNT(o.order_id) AS total_orders
FROM olist_customers_dataset AS c
INNER JOIN olist_orders_dataset AS o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_unique_id
ORDER BY total_orders DESC
LIMIT 10;
-- ======================================================
-- Query 08 : Customer Distribution by State
-- ======================================================
-- Business Question:
-- Which states have the largest number of customers?

SELECT
    c.customer_state,
    COUNT(DISTINCT c.customer_unique_id) AS total_customers
FROM olist_customers_dataset AS c
GROUP BY c.customer_state
ORDER BY total_customers DESC;
-- ======================================================
-- Query 09 : Top Customer Cities
-- ======================================================
-- Business Question:
-- Which cities have the highest number of customers?

SELECT
    c.customer_city,
    COUNT(DISTINCT c.customer_unique_id) AS total_customers
FROM olist_customers_dataset AS c
GROUP BY c.customer_city
ORDER BY total_customers DESC
LIMIT 10;
-- ======================================================
-- Query 10 : Repeat Customers
-- ======================================================
-- Business Question:
-- Which customers placed more than one order?

SELECT
    c.customer_unique_id,
    COUNT(o.order_id) AS total_orders
FROM olist_customers_dataset AS c
INNER JOIN olist_orders_dataset AS o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_unique_id
HAVING COUNT(o.order_id) > 1
ORDER BY total_orders DESC
LIMIT 10;
-- ======================================================
-- Section 3 : Sales Analysis
-- ======================================================
-- ======================================================
-- Query 11 : Monthly Revenue Trend
-- ======================================================
-- Business Question:
-- How has revenue changed over time?

SELECT
    TO_CHAR(
        TO_TIMESTAMP(o.order_purchase_timestamp,'YYYY-MM-DD HH24:MI:SS'),
        'YYYY-MM'
    ) AS order_month,
    ROUND(SUM(pay.payment_value)::numeric,2) AS total_revenue
FROM olist_orders_dataset AS o
INNER JOIN olist_order_payments_dataset AS pay
    ON o.order_id = pay.order_id
GROUP BY order_month
ORDER BY order_month;
-- ======================================================
-- Query 12 : Monthly Order Trend
-- ======================================================
-- Business Question:
-- How many orders were placed each month?

SELECT
    TO_CHAR(
        TO_TIMESTAMP(order_purchase_timestamp,'YYYY-MM-DD HH24:MI:SS'),
        'YYYY-MM'
    ) AS order_month,
    COUNT(order_id) AS total_orders
FROM olist_orders_dataset
GROUP BY order_month
ORDER BY order_month;
-- ======================================================
-- Query 13 : Revenue by Payment Type
-- ======================================================
-- Business Question:
-- Which payment methods generate the highest revenue?

SELECT
    pay.payment_type,
    ROUND(SUM(pay.payment_value)::numeric,2) AS total_revenue
FROM olist_order_payments_dataset AS pay
GROUP BY pay.payment_type
ORDER BY total_revenue DESC;
-- ======================================================
-- Query 14 : Average Payment Value by Payment Type
-- ======================================================
-- Business Question:
-- What is the average payment value for each payment method?

SELECT
    pay.payment_type,
    ROUND(AVG(pay.payment_value)::numeric,2) AS average_payment
FROM olist_order_payments_dataset AS pay
GROUP BY pay.payment_type
ORDER BY average_payment DESC;
-- ======================================================
-- Query 15 : Order Status Distribution
-- ======================================================
-- Business Question:
-- How are orders distributed across different statuses?

SELECT
    o.order_status,
    COUNT(*) AS total_orders
FROM olist_orders_dataset AS o
GROUP BY o.order_status
ORDER BY total_orders DESC;
-- ======================================================
-- Section 4 : Product Analysis
-- ======================================================
-- ======================================================
-- Query 16 : Top Selling Product Categories
-- ======================================================
-- Business Question:
-- Which product categories sold the highest number of items?

SELECT
    p.product_category_name,
    COUNT(*) AS total_items_sold
FROM olist_order_items_dataset AS oi
INNER JOIN olist_products_dataset AS p
    ON oi.product_id = p.product_id
GROUP BY p.product_category_name
ORDER BY total_items_sold DESC
LIMIT 10;
-- ======================================================
-- Query 17 : Highest Revenue Product Categories
-- ======================================================
-- Business Question:
-- Which product categories generated the highest revenue?

SELECT
    p.product_category_name,
    ROUND(SUM(oi.price)::numeric,2) AS total_revenue
FROM olist_order_items_dataset AS oi
INNER JOIN olist_products_dataset AS p
    ON oi.product_id = p.product_id
GROUP BY p.product_category_name
ORDER BY total_revenue DESC
LIMIT 10;
-- ======================================================
-- Query 18 : Highest Average Product Price by Category
-- ======================================================
-- Business Question:
-- Which product categories have the highest average product price?

SELECT
    p.product_category_name,
    ROUND(AVG(oi.price)::numeric,2) AS average_price
FROM olist_order_items_dataset AS oi
INNER JOIN olist_products_dataset AS p
    ON oi.product_id = p.product_id
GROUP BY p.product_category_name
HAVING COUNT(*) >= 30
ORDER BY average_price DESC
LIMIT 10;
-- ======================================================
-- Query 19 : Highest Rated Product Categories
-- ======================================================
-- Business Question:
-- Which product categories have the highest customer satisfaction?

SELECT
    p.product_category_name,
    ROUND(AVG(r.review_score)::numeric,2) AS average_review_score,
    COUNT(r.review_id) AS total_reviews
FROM olist_order_items_dataset AS oi
INNER JOIN olist_products_dataset AS p
    ON oi.product_id = p.product_id
INNER JOIN olist_order_reviews_dataset AS r
    ON oi.order_id = r.order_id
GROUP BY p.product_category_name
HAVING COUNT(r.review_id) >= 30
ORDER BY average_review_score DESC,
         total_reviews DESC
LIMIT 10;
-- ======================================================
-- Query 20 : Lowest Average Product Price by Category
-- ======================================================
-- Business Question:
-- Which product categories have the lowest average product price?

SELECT
    p.product_category_name,
    ROUND(AVG(oi.price)::numeric,2) AS average_price
FROM olist_order_items_dataset AS oi
INNER JOIN olist_products_dataset AS p
    ON oi.product_id = p.product_id
GROUP BY p.product_category_name
HAVING COUNT(*) >= 30
ORDER BY average_price ASC
LIMIT 10;
-- ======================================================
-- Section 5 : Seller Analysis
-- ======================================================
-- ======================================================
-- Query 21 : Top Sellers by Total Revenue
-- ======================================================
-- Business Question:
-- Which sellers generated the highest total revenue?

SELECT
    oi.seller_id,
    ROUND(SUM(oi.price)::numeric,2) AS total_revenue
FROM olist_order_items_dataset AS oi
GROUP BY oi.seller_id
ORDER BY total_revenue DESC
LIMIT 10;
-- ======================================================
-- Query 22 : Sellers with the Highest Number of Orders
-- ======================================================
-- Business Question:
-- Which sellers fulfilled the highest number of orders?

SELECT
    oi.seller_id,
    COUNT(DISTINCT oi.order_id) AS total_orders
FROM olist_order_items_dataset AS oi
GROUP BY oi.seller_id
ORDER BY total_orders DESC
LIMIT 10;
-- ======================================================
-- Query 23 : Sellers with the Highest Average Order Value
-- ======================================================
-- Business Question:
-- Which sellers have the highest average order value?

SELECT
    oi.seller_id,
    ROUND(AVG(oi.price)::numeric,2) AS average_order_value,
    COUNT(DISTINCT oi.order_id) AS total_orders
FROM olist_order_items_dataset AS oi
GROUP BY oi.seller_id
HAVING COUNT(DISTINCT oi.order_id) >= 30
ORDER BY average_order_value DESC
LIMIT 10;
-- ======================================================
-- Query 24 : Seller Distribution by State
-- ======================================================
-- Business Question:
-- Which states have the largest number of sellers?

SELECT
    s.seller_state,
    COUNT(*) AS total_sellers
FROM olist_sellers_dataset AS s
GROUP BY s.seller_state
ORDER BY total_sellers DESC;
-- ======================================================
-- Query 25 : Revenue by Seller State
-- ======================================================
-- Business Question:
-- Which seller states generate the highest revenue?

SELECT
    s.seller_state,
    ROUND(SUM(oi.price)::numeric,2) AS total_revenue
FROM olist_order_items_dataset AS oi
INNER JOIN olist_sellers_dataset AS s
    ON oi.seller_id = s.seller_id
GROUP BY s.seller_state
ORDER BY total_revenue DESC;
-- ======================================================
-- Section 6 : Business Insights
-- ======================================================
-- ======================================================
-- Query 26 : Top 10 States by Revenue
-- ======================================================
-- Business Question:
-- Which customer states generate the highest revenue?

SELECT
    c.customer_state,
    ROUND(SUM(pay.payment_value)::numeric,2) AS total_revenue
FROM olist_customers_dataset AS c
INNER JOIN olist_orders_dataset AS o
    ON c.customer_id = o.customer_id
INNER JOIN olist_order_payments_dataset AS pay
    ON o.order_id = pay.order_id
GROUP BY c.customer_state
ORDER BY total_revenue DESC
LIMIT 10;
-- ======================================================
-- Query 27 : Top 10 Cities by Revenue
-- ======================================================
-- Business Question:
-- Which customer cities generate the highest revenue?

SELECT
    c.customer_city,
    ROUND(SUM(pay.payment_value)::numeric,2) AS total_revenue
FROM olist_customers_dataset AS c
INNER JOIN olist_orders_dataset AS o
    ON c.customer_id = o.customer_id
INNER JOIN olist_order_payments_dataset AS pay
    ON o.order_id = pay.order_id
GROUP BY c.customer_city
ORDER BY total_revenue DESC
LIMIT 10;
-- ======================================================
-- Query 28 : Order Status Distribution
-- ======================================================
-- Business Question:
-- What is the distribution of order statuses?

SELECT
    order_status,
    COUNT(*) AS total_orders,
    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (),
        2
    ) AS percentage
FROM olist_orders_dataset
GROUP BY order_status
ORDER BY total_orders DESC;
-- ======================================================
-- Query 29 : Orders by Weekday
-- ======================================================
-- Business Question:
-- On which weekdays do customers place the most orders?

SELECT
    TO_CHAR(
        TO_TIMESTAMP(order_purchase_timestamp,'YYYY-MM-DD HH24:MI:SS'),
        'Day'
    ) AS weekday,
    COUNT(*) AS total_orders
FROM olist_orders_dataset
GROUP BY weekday
ORDER BY total_orders DESC;
-- ======================================================
-- Query 30 : Monthly Sales Growth
-- ======================================================
-- Business Question:
-- How has monthly revenue changed over time?

SELECT
    TO_CHAR(
        TO_TIMESTAMP(o.order_purchase_timestamp,'YYYY-MM-DD HH24:MI:SS'),
        'YYYY-MM'
    ) AS order_month,
    ROUND(SUM(pay.payment_value)::numeric,2) AS total_revenue
FROM olist_orders_dataset AS o
INNER JOIN olist_order_payments_dataset AS pay
    ON o.order_id = pay.order_id
GROUP BY order_month
ORDER BY order_month;