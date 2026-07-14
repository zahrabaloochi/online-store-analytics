/*
==========================================================
Project     : Online Store Analytics
Phase       : 02 - Data Quality Audit
Database    : PostgreSQL
Author      : Zahra

Description:
Evaluate data quality before starting business analysis.
==========================================================
*/

-- ======================================================
-- Section 1 : Database Profiling
-- ======================================================

-- ======================================================
-- Query 01 : Total Customers
-- ======================================================
-- Business Question:
-- How many customer records exist in the database?

SELECT COUNT(*) AS total_customers
FROM olist_customers_dataset AS c;


-- ======================================================
-- Query 02 : Total Orders
-- ======================================================
-- Business Question:
-- How many orders exist in the database?

SELECT COUNT(*) AS total_orders
FROM olist_orders_dataset AS o;


-- ======================================================
-- Query 03 : Total Products
-- ======================================================
-- Business Question:
-- How many products exist in the database?

SELECT COUNT(*) AS total_products
FROM olist_products_dataset AS p;


-- ======================================================
-- Query 04 : Total Sellers
-- ======================================================
-- Business Question:
-- How many sellers exist in the database?

SELECT COUNT(*) AS total_sellers
FROM olist_sellers_dataset AS s;


-- ======================================================
-- Query 05 : Total Reviews
-- ======================================================
-- Business Question:
-- How many customer reviews exist?

SELECT COUNT(*) AS total_reviews
FROM olist_order_reviews_dataset AS r;


-- ======================================================
-- Query 06 : Total Payments
-- ======================================================
-- Business Question:
-- How many payment records exist?

SELECT COUNT(*) AS total_payments
FROM olist_order_payments_dataset AS pay;



-- ======================================================
-- Section 2 : Missing Values Assessment
-- ======================================================

-- ======================================================
-- Query 07 : Missing Values in Customers
-- ======================================================
-- Business Question:
-- Are there any missing values in the customers table?

SELECT
    COUNT(*) AS total_rows,
    COUNT(customer_id) AS customer_id,
    COUNT(customer_unique_id) AS customer_unique_id,
    COUNT(customer_city) AS customer_city,
    COUNT(customer_state) AS customer_state
FROM olist_customers_dataset AS c;


-- ======================================================
-- Query 08 : Missing Values in Orders
-- ======================================================
-- Business Question:
-- Are there any missing values in the orders table?

SELECT
    COUNT(*) AS total_rows,
    COUNT(order_id) AS order_id,
    COUNT(customer_id) AS customer_id,
    COUNT(order_status) AS order_status,
    COUNT(order_purchase_timestamp) AS order_purchase_timestamp
FROM olist_orders_dataset AS o;


-- ======================================================
-- Query 09 : Missing Values in Products
-- ======================================================
-- Business Question:
-- Are there any missing values in the products table?

SELECT
    COUNT(*) AS total_rows,
    COUNT(product_id) AS product_id,
    COUNT(product_category_name) AS product_category_name,
    COUNT(product_name_lenght) AS product_name_lenght,
    COUNT(product_description_lenght) AS product_description_lenght,
    COUNT(product_photos_qty) AS product_photos_qty,
    COUNT(product_weight_g) AS product_weight_g,
    COUNT(product_length_cm) AS product_length_cm,
    COUNT(product_height_cm) AS product_height_cm,
    COUNT(product_width_cm) AS product_width_cm
FROM olist_products_dataset AS p;


-- ======================================================
-- Query 10 : Missing Values in Payments
-- ======================================================
-- Business Question:
-- Are there any missing values in the payments table?

SELECT
    COUNT(*) AS total_rows,
    COUNT(payment_type) AS payment_type,
    COUNT(payment_value) AS payment_value
FROM olist_order_payments_dataset AS pay;


-- ======================================================
-- Query 11 : Missing Values in Reviews
-- ======================================================
-- Business Question:
-- Are there any missing values in the reviews table?

SELECT
    COUNT(*) AS total_rows,
    COUNT(review_score) AS review_score
FROM olist_order_reviews_dataset AS r;


-- ======================================================
-- Query 12 : Missing Values in Sellers
-- ======================================================
-- Business Question:
-- Are there any missing values in the sellers table?

SELECT
    COUNT(*) AS total_rows,
    COUNT(seller_city) AS seller_city,
    COUNT(seller_state) AS seller_state
FROM olist_sellers_dataset AS s;


-- ======================================================
-- Query 13 : Missing Values in Category Translation
-- ======================================================
-- Business Question:
-- Are there any missing values in the category translation table?

SELECT
    COUNT(*) AS total_rows,
    COUNT(product_category_name) AS product_category_name,
    COUNT(product_category_name_english) AS product_category_name_english
FROM product_category_name_translation AS pct;



-- ======================================================
-- Section 3 : Duplicate Records Assessment
-- ======================================================

-- ======================================================
-- Query 14 : Duplicate Customer IDs
-- ======================================================
-- Business Question:
-- Are there any duplicate customer IDs?

SELECT COUNT(*) AS duplicate_customer_ids
FROM (
    SELECT customer_id
    FROM olist_customers_dataset
    GROUP BY customer_id
    HAVING COUNT(*) > 1
) AS duplicate_customers;


-- ======================================================
-- Query 15 : Duplicate Customer Unique IDs
-- ======================================================
-- Business Question:
-- Are there duplicate customer unique IDs?

SELECT COUNT(*) AS duplicate_customer_unique_ids
FROM (
    SELECT customer_unique_id
    FROM olist_customers_dataset
    GROUP BY customer_unique_id
    HAVING COUNT(*) > 1
) AS duplicate_customer_unique;


-- ======================================================
-- Query 16 : Duplicate Order IDs
-- ======================================================
-- Business Question:
-- Are there duplicate order IDs?

SELECT COUNT(*) AS duplicate_order_ids
FROM (
    SELECT order_id
    FROM olist_orders_dataset
    GROUP BY order_id
    HAVING COUNT(*) > 1
) AS duplicate_orders;


-- ======================================================
-- Query 17 : Duplicate Product IDs
-- ======================================================
-- Business Question:
-- Are there duplicate product IDs?

SELECT COUNT(*) AS duplicate_product_ids
FROM (
    SELECT product_id
    FROM olist_products_dataset
    GROUP BY product_id
    HAVING COUNT(*) > 1
) AS duplicate_products;


-- ======================================================
-- Query 18 : Duplicate Seller IDs
-- ======================================================
-- Business Question:
-- Are there duplicate seller IDs?

SELECT COUNT(*) AS duplicate_seller_ids
FROM (
    SELECT seller_id
    FROM olist_sellers_dataset
    GROUP BY seller_id
    HAVING COUNT(*) > 1
) AS duplicate_sellers;


-- ======================================================
-- Query 19 : Duplicate Review IDs
-- ======================================================
-- Business Question:
-- Are there duplicate review IDs?

SELECT COUNT(*) AS duplicate_review_ids
FROM (
    SELECT review_id
    FROM olist_order_reviews_dataset
    GROUP BY review_id
    HAVING COUNT(*) > 1
) AS duplicate_reviews;


-- ======================================================
-- Query 20 : Duplicate Product Categories
-- ======================================================
-- Business Question:
-- Are there duplicate product category names?

SELECT COUNT(*) AS duplicate_categories
FROM (
    SELECT product_category_name
    FROM product_category_name_translation
    GROUP BY product_category_name
    HAVING COUNT(*) > 1
) AS duplicate_categories;
-- ======================================================
-- Section 4 : Relationship Validation
-- ======================================================
-- ======================================================
-- Query 21 : Orders Without Customers
-- ======================================================
-- Business Question:
-- Are there any orders without matching customers?

SELECT COUNT(*) AS orders_without_customers
FROM olist_orders_dataset AS o
LEFT JOIN olist_customers_dataset AS c
ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL;
-- ======================================================
-- Query 22 : Order Items Without Orders
-- ======================================================
-- Business Question:
-- Are there any order items without matching orders?

SELECT COUNT(*) AS order_items_without_orders
FROM olist_order_items_dataset AS oi
LEFT JOIN olist_orders_dataset AS o
ON oi.order_id = o.order_id
WHERE o.order_id IS NULL;
-- ======================================================
-- Query 23 : Order Items Without Products
-- ======================================================
-- Business Question:
-- Are there any order items without matching products?

SELECT COUNT(*) AS order_items_without_products
FROM olist_order_items_dataset AS oi
LEFT JOIN olist_products_dataset AS p
ON oi.product_id = p.product_id
WHERE p.product_id IS NULL;
-- ======================================================
-- Query 24 : Order Items Without Sellers
-- ======================================================
-- Business Question:
-- Are there any order items without matching sellers?

SELECT COUNT(*) AS order_items_without_sellers
FROM olist_order_items_dataset AS oi
LEFT JOIN olist_sellers_dataset AS s
ON oi.seller_id = s.seller_id
WHERE s.seller_id IS NULL;
-- ======================================================
-- Query 25 : Payments Without Orders
-- ======================================================
-- Business Question:
-- Are there any payments without matching orders?

SELECT COUNT(*) AS payments_without_orders
FROM olist_order_payments_dataset AS pay
LEFT JOIN olist_orders_dataset AS o
ON pay.order_id = o.order_id
WHERE o.order_id IS NULL;
-- ======================================================
-- Query 26 : Reviews Without Orders
-- ======================================================
-- Business Question:
-- Are there any reviews without matching orders?

SELECT COUNT(*) AS reviews_without_orders
FROM olist_order_reviews_dataset AS r
LEFT JOIN olist_orders_dataset AS o
ON r.order_id = o.order_id
WHERE o.order_id IS NULL;
-- ======================================================
-- Section 5 : Data Consistency Validation
-- ======================================================
-- ======================================================
-- Query 27 : Negative Payment Values
-- ======================================================
-- Business Question:
-- Are there any negative payment values?

SELECT COUNT(*) AS negative_payment_values
FROM olist_order_payments_dataset AS pay
WHERE payment_value < 0;
-- ======================================================
-- Query 28 : Invalid Review Scores
-- ======================================================
-- Business Question:
-- Are there any review scores outside the valid range (1–5)?

SELECT COUNT(*) AS invalid_review_scores
FROM olist_order_reviews_dataset AS r
WHERE review_score NOT BETWEEN 1 AND 5;
-- ======================================================
-- Query 29 : Invalid Payment Installments
-- ======================================================
-- Business Question:
-- Are there any payment installments less than or equal to zero?

SELECT COUNT(*) AS invalid_installments
FROM olist_order_payments_dataset AS pay
WHERE payment_installments <= 0;
-- ======================================================
-- Query 30 : Invalid Product Weight
-- ======================================================
-- Business Question:
-- Are there any products with zero or negative weight?

SELECT COUNT(*) AS invalid_product_weight
FROM olist_products_dataset AS p
WHERE product_weight_g <= 0;
-- ======================================================
-- Query 31 : Invalid Product Length
-- ======================================================
-- Business Question:
-- Are there any products with zero or negative length?

SELECT COUNT(*) AS invalid_product_length
FROM olist_products_dataset AS p
WHERE product_length_cm <= 0;
-- ======================================================
-- Query 32 : Invalid Product Height
-- ======================================================
-- Business Question:
-- Are there any products with zero or negative height?

SELECT COUNT(*) AS invalid_product_height
FROM olist_products_dataset AS p
WHERE product_height_cm <= 0;
-- ======================================================
-- Query 33 : Invalid Product Width
-- ======================================================
-- Business Question:
-- Are there any products with zero or negative width?

SELECT COUNT(*) AS invalid_product_width
FROM olist_products_dataset AS p
WHERE product_width_cm <= 0;
-- ======================================================
-- Query 34 : Distinct Order Statuses
-- ======================================================
-- Business Question:
-- What order statuses exist in the dataset?

SELECT DISTINCT order_status
FROM olist_orders_dataset
ORDER BY order_status;
-- ======================================================
-- Query 35 : Future Purchase Dates
-- ======================================================
-- Business Question:
-- Are there any purchase dates in the future?

SELECT COUNT(*) AS future_purchase_dates
FROM olist_orders_dataset AS o
WHERE CAST(order_purchase_timestamp AS TIMESTAMP) > CURRENT_TIMESTAMP;