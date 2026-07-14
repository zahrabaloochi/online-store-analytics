/*
==========================================================
Project     : Online Store Analytics
Phase       : 07 - Views
Database    : PostgreSQL
Author      : Zahra

Description:
Reusable Views for BI Dashboards
==========================================================
*/
DROP VIEW IF EXISTS vw_sales_summary CASCADE;
DROP VIEW IF EXISTS vw_customer_summary CASCADE;
DROP VIEW IF EXISTS vw_product_summary CASCADE;
DROP VIEW IF EXISTS vw_seller_summary CASCADE;
DROP VIEW IF EXISTS vw_monthly_sales CASCADE;
DROP VIEW IF EXISTS vw_payment_summary CASCADE;
-- ======================================================
-- View 01 : Sales Summary
-- ======================================================

CREATE OR REPLACE VIEW vw_sales_summary AS

SELECT

    o.order_id,
    o.customer_id,
    o.order_status,
    o.order_purchase_timestamp,

    ROUND(SUM(pay.payment_value)::numeric,2) AS total_payment

FROM olist_orders_dataset o

INNER JOIN olist_order_payments_dataset pay

ON o.order_id=pay.order_id

GROUP BY

o.order_id,
o.customer_id,
o.order_status,
o.order_purchase_timestamp;
-- ======================================================
-- View 02 : Customer Summary
-- ======================================================

CREATE OR REPLACE VIEW vw_customer_summary AS

SELECT

    c.customer_unique_id,

    c.customer_city,

    c.customer_state,

    COUNT(DISTINCT o.order_id) AS total_orders,

    ROUND(SUM(pay.payment_value)::numeric,2) AS total_spent

FROM olist_customers_dataset c

INNER JOIN olist_orders_dataset o

ON c.customer_id=o.customer_id

INNER JOIN olist_order_payments_dataset pay

ON o.order_id=pay.order_id

GROUP BY

c.customer_unique_id,
c.customer_city,
c.customer_state;
-- ======================================================
-- View 03 : Product Summary
-- ======================================================

CREATE OR REPLACE VIEW vw_product_summary AS

SELECT

    oi.product_id,

    p.product_category_name,

    COUNT(*) AS total_sales,

    ROUND(SUM(oi.price)::numeric,2) AS total_revenue,

    ROUND(AVG(oi.price)::numeric,2) AS average_price

FROM olist_order_items_dataset oi

INNER JOIN olist_products_dataset p

ON oi.product_id=p.product_id

GROUP BY

oi.product_id,
p.product_category_name;
-- ======================================================
-- View 04 : Seller Summary
-- ======================================================

CREATE OR REPLACE VIEW vw_seller_summary AS

SELECT

    oi.seller_id,

    s.seller_state,

    COUNT(DISTINCT oi.order_id) AS total_orders,

    ROUND(SUM(oi.price)::numeric,2) AS total_revenue,

    ROUND(AVG(oi.price)::numeric,2) AS average_order_value

FROM olist_order_items_dataset oi

INNER JOIN olist_sellers_dataset s

ON oi.seller_id=s.seller_id

GROUP BY

oi.seller_id,
s.seller_state;
-- ======================================================
-- View 05 : Monthly Sales Summary
-- ======================================================

CREATE OR REPLACE VIEW vw_monthly_sales AS

WITH monthly_sales AS
(
    SELECT

        order_id,

        TO_CHAR(
            TO_TIMESTAMP(order_purchase_timestamp,'YYYY-MM-DD HH24:MI:SS'),
            'YYYY-MM'
        ) AS order_month

    FROM olist_orders_dataset
)

SELECT

    ms.order_month,

    COUNT(ms.order_id) AS total_orders,

    ROUND(SUM(pay.payment_value)::numeric,2) AS total_revenue

FROM monthly_sales ms

INNER JOIN olist_order_payments_dataset pay

ON ms.order_id=pay.order_id

GROUP BY

ms.order_month;
-- ======================================================
-- View 06 : Payment Summary
-- ======================================================

CREATE OR REPLACE VIEW vw_payment_summary AS

SELECT

    payment_type,

    COUNT(*) AS total_payments,

    ROUND(SUM(payment_value)::numeric,2) AS total_revenue,

    ROUND(AVG(payment_value)::numeric,2) AS average_payment

FROM olist_order_payments_dataset

GROUP BY

payment_type;