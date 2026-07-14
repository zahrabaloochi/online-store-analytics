/*
==========================================================
Project     : Online Store Analytics
Phase       : 03 - SQL JOIN Operations
Database    : PostgreSQL
Author      : Zahra

Description:
Understand relationships between business tables and
prepare the foundation for business analysis.
==========================================================
*/

-- ======================================================
-- Section 1 : Understanding Table Relationships
-- ======================================================

-- ======================================================
-- Query 01 : Customers and Their Orders
-- ======================================================
-- Business Question:
-- Which customers have placed orders?

SELECT
    c.customer_unique_id,
    o.order_id,
    o.order_status,
    o.order_purchase_timestamp
FROM olist_customers_dataset AS c
INNER JOIN olist_orders_dataset AS o
    ON c.customer_id = o.customer_id
LIMIT 20;


-- ======================================================
-- Query 02 : Orders and Order Items
-- ======================================================
-- Business Question:
-- Which products are included in each order?

SELECT
    o.order_id,
    oi.order_item_id,
    oi.product_id,
    oi.seller_id
FROM olist_orders_dataset AS o
INNER JOIN olist_order_items_dataset AS oi
    ON o.order_id = oi.order_id
LIMIT 20;


-- ======================================================
-- Query 03 : Order Items and Products
-- ======================================================
-- Business Question:
-- Which products were sold and what are their categories?

SELECT
    oi.order_id,
    p.product_id,
    p.product_category_name
FROM olist_order_items_dataset AS oi
INNER JOIN olist_products_dataset AS p
    ON oi.product_id = p.product_id
LIMIT 20;


-- ======================================================
-- Query 04 : Orders and Payments
-- ======================================================
-- Business Question:
-- How was each order paid?

SELECT
    o.order_id,
    pay.payment_type,
    pay.payment_installments,
    pay.payment_value
FROM olist_orders_dataset AS o
INNER JOIN olist_order_payments_dataset AS pay
    ON o.order_id = pay.order_id
LIMIT 20;


-- ======================================================
-- Query 05 : Orders and Reviews
-- ======================================================
-- Business Question:
-- What review score did each order receive?

SELECT
    o.order_id,
    r.review_score,
    r.review_creation_date
FROM olist_orders_dataset AS o
INNER JOIN olist_order_reviews_dataset AS r
    ON o.order_id = r.order_id
LIMIT 20;


-- ======================================================
-- Section 2 : Customer Analysis
-- ======================================================

-- ======================================================
-- Query 06 : Top Cities by Number of Customers
-- ======================================================
-- Business Question:
-- Which cities have the highest number of unique customers?

SELECT
    c.customer_city,
    COUNT(DISTINCT c.customer_unique_id) AS total_customers
FROM olist_customers_dataset AS c
GROUP BY c.customer_city
ORDER BY total_customers DESC
LIMIT 10;
-- ======================================================
-- Query 07 : Customers with Multiple Orders
-- ======================================================
-- Business Question:
-- How many orders has each customer placed?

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
-- Query 08 : Average Number of Orders per Customer
-- ======================================================
-- Business Question:
-- What is the average number of orders placed by each customer?

SELECT
    ROUND(
        COUNT(o.order_id)::numeric /
        COUNT(DISTINCT c.customer_unique_id),
        2
    ) AS average_orders_per_customer
FROM olist_customers_dataset AS c
INNER JOIN olist_orders_dataset AS o
    ON c.customer_id = o.customer_id;
    -- ======================================================
-- Query 09 : Customer Distribution by State
-- ======================================================
-- Business Question:
-- Which states have the highest number of unique customers?

SELECT
    c.customer_state,
    COUNT(DISTINCT c.customer_unique_id) AS total_customers
FROM olist_customers_dataset AS c
GROUP BY c.customer_state
ORDER BY total_customers DESC
LIMIT 10;

-- ======================================================
-- Section 3 : Sales Analysis
-- ======================================================
-- ======================================================
-- Query 10 : Total Revenue
-- ======================================================
-- Business Question:
-- What is the total revenue generated by the platform?

SELECT
    ROUND(SUM(payment_value)::numeric, 2) AS total_revenue
FROM olist_order_payments_dataset AS pay;
-- ======================================================
-- Query 11 : Average Order Value
-- ======================================================
-- Business Question:
-- What is the average payment value per order?

SELECT
    ROUND(AVG(payment_value)::numeric, 2) AS average_order_value
FROM olist_order_payments_dataset AS pay;
-- ======================================================
-- Query 12 : Payment Methods Distribution
-- ======================================================
-- Business Question:
-- Which payment methods are used most frequently?

SELECT
    pay.payment_type,
    COUNT(*) AS total_payments
FROM olist_order_payments_dataset AS pay
GROUP BY pay.payment_type
ORDER BY total_payments DESC;
-- ======================================================
-- Query 13 : Revenue by Payment Method
-- ======================================================
-- Business Question:
-- Which payment method generates the highest revenue?

SELECT
    pay.payment_type,
    ROUND(SUM(pay.payment_value)::numeric, 2) AS total_revenue
FROM olist_order_payments_dataset AS pay
GROUP BY pay.payment_type
ORDER BY total_revenue DESC;
-- ======================================================
-- Query 14 : Average Revenue by Payment Method
-- ======================================================
-- Business Question:
-- Which payment method has the highest average payment value?

SELECT
    pay.payment_type,
    ROUND(AVG(pay.payment_value)::numeric, 2) AS average_payment_value
FROM olist_order_payments_dataset AS pay
GROUP BY pay.payment_type
ORDER BY average_payment_value DESC;

-- ======================================================
-- Section 4 : Product Analysis
-- ======================================================

-- ======================================================
-- Query 15 : Top Selling Product Categories
-- ======================================================
-- Business Question:
-- Which product categories have sold the highest number of items?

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
-- Query 16 : Top Selling Products
-- ======================================================
-- Business Question:
-- Which products were sold the most?

SELECT
    oi.product_id,
    COUNT(*) AS total_sales
FROM olist_order_items_dataset AS oi
GROUP BY oi.product_id
ORDER BY total_sales DESC
LIMIT 10;
-- ======================================================
-- Query 17 : Revenue by Product Category
-- ======================================================
-- Business Question:
-- Which product categories generate the highest revenue?

SELECT
    p.product_category_name,
    ROUND(SUM(oi.price)::numeric, 2) AS total_revenue
FROM olist_order_items_dataset AS oi
INNER JOIN olist_products_dataset AS p
    ON oi.product_id = p.product_id
GROUP BY p.product_category_name
ORDER BY total_revenue DESC
LIMIT 10;
-- ======================================================
-- Query 18 : Average Product Price by Category
-- ======================================================
-- Business Question:
-- Which product categories have the highest average selling price?

SELECT
    p.product_category_name,
    ROUND(AVG(oi.price)::numeric, 2) AS average_price
FROM olist_order_items_dataset AS oi
INNER JOIN olist_products_dataset AS p
    ON oi.product_id = p.product_id
GROUP BY p.product_category_name
ORDER BY average_price DESC
LIMIT 10;
-- ======================================================
-- Query 19 : Highest Rated Product Categories
-- ======================================================
-- Business Question:
-- Which product categories have the highest average customer review score?

SELECT
    p.product_category_name,
    ROUND(AVG(r.review_score)::numeric, 2) AS average_review_score,
    COUNT(r.review_id) AS total_reviews
FROM olist_products_dataset AS p
INNER JOIN olist_order_items_dataset AS oi
    ON p.product_id = oi.product_id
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
-- Which product categories have the lowest average selling price?

SELECT
    p.product_category_name,
    ROUND(AVG(oi.price)::numeric, 2) AS average_price
FROM olist_order_items_dataset AS oi
INNER JOIN olist_products_dataset AS p
    ON oi.product_id = p.product_id
GROUP BY p.product_category_name
ORDER BY average_price ASC
LIMIT 10;
-- ======================================================
-- Section 5 : Seller Analysis
-- ======================================================

-- ======================================================
-- Query 21 : Top Sellers by Revenue
-- ======================================================
-- Business Question:
-- Which sellers generated the highest total revenue?

SELECT
    oi.seller_id,
    ROUND(SUM(oi.price)::numeric, 2) AS total_revenue
FROM olist_order_items_dataset AS oi
GROUP BY oi.seller_id
ORDER BY total_revenue DESC
LIMIT 10;
-- ======================================================
-- Query 22 : Top Sellers by Number of Orders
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
-- Query 23 : Average Revenue per Seller
-- ======================================================
-- Business Question:
-- What is the average revenue generated by each seller?

SELECT
    oi.seller_id,
    ROUND(AVG(oi.price)::numeric, 2) AS average_revenue_per_item
FROM olist_order_items_dataset AS oi
GROUP BY oi.seller_id
ORDER BY average_revenue_per_item DESC
LIMIT 10;
-- ======================================================
-- Query 24 : Seller Distribution by State
-- ======================================================
-- Business Question:
-- Which states have the highest number of sellers?

SELECT
    s.seller_state,
    COUNT(*) AS total_sellers
FROM olist_sellers_dataset AS s
GROUP BY s.seller_state
ORDER BY total_sellers DESC;
-- ======================================================
-- Query 25 : Average Revenue by Seller State
-- ======================================================
-- Business Question:
-- Which seller states have the highest average revenue?

SELECT
    s.seller_state,
    ROUND(AVG(oi.price)::numeric,2) AS average_revenue
FROM olist_sellers_dataset AS s
INNER JOIN olist_order_items_dataset AS oi
ON s.seller_id = oi.seller_id
GROUP BY s.seller_state
ORDER BY average_revenue DESC;
-- ======================================================
-- Query 26 : Total Revenue by Seller State
-- ======================================================
-- Business Question:
-- Which seller states generate the highest revenue?

SELECT
    s.seller_state,
    ROUND(SUM(oi.price)::numeric,2) AS total_revenue
FROM olist_sellers_dataset AS s
INNER JOIN olist_order_items_dataset AS oi
ON s.seller_id = oi.seller_id
GROUP BY s.seller_state
ORDER BY total_revenue DESC;
-- ======================================================
-- Query 27 : Sellers with the Highest Average Review Score
-- ======================================================
-- Business Question:
-- Which sellers receive the highest average customer review scores?

SELECT
    oi.seller_id,
    ROUND(AVG(r.review_score)::numeric, 2) AS average_review_score,
    COUNT(r.review_id) AS total_reviews
FROM olist_order_items_dataset AS oi
INNER JOIN olist_order_reviews_dataset AS r
    ON oi.order_id = r.order_id
GROUP BY oi.seller_id
HAVING COUNT(r.review_id) >= 30
ORDER BY average_review_score DESC,
         total_reviews DESC
LIMIT 10;
-- ======================================================
-- Query 28 : Sellers with the Lowest Average Review Score
-- ======================================================
-- Business Question:
-- Which sellers receive the lowest average customer review scores?

SELECT
    oi.seller_id,
    ROUND(AVG(r.review_score)::numeric, 2) AS average_review_score,
    COUNT(r.review_id) AS total_reviews
FROM olist_order_items_dataset AS oi
INNER JOIN olist_order_reviews_dataset AS r
    ON oi.order_id = r.order_id
GROUP BY oi.seller_id
HAVING COUNT(r.review_id) >= 30
ORDER BY average_review_score ASC,
         total_reviews DESC
LIMIT 10;
-- ======================================================
-- Query 29 : Sellers with the Highest Number of Unique Customers
-- ======================================================
-- Business Question:
-- Which sellers have served the largest number of unique customers?

SELECT
    oi.seller_id,
    COUNT(DISTINCT c.customer_unique_id) AS unique_customers
FROM olist_order_items_dataset AS oi
INNER JOIN olist_orders_dataset AS o
    ON oi.order_id = o.order_id
INNER JOIN olist_customers_dataset AS c
    ON o.customer_id = c.customer_id
GROUP BY oi.seller_id
ORDER BY unique_customers DESC
LIMIT 10;
-- ======================================================
-- Query 30 : Sellers with the Highest Average Order Value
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