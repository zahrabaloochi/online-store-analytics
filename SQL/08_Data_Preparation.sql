/*
==========================================================
Project     : Online Store Analytics
Phase       : 08 - Data Preparation
Database    : PostgreSQL
Author      : Zahra

Description:
Preparing data for analysis and reporting
==========================================================
*/
-- ======================================================
-- Query 01 : Create Analysis Schema
-- ======================================================

CREATE SCHEMA IF NOT EXISTS analysis;
-- ======================================================
-- Query 02 : Clean Orders
-- ======================================================

CREATE OR REPLACE VIEW analysis.clean_orders AS

SELECT

    order_id,

    customer_id,

    order_status,

    TO_TIMESTAMP(
        order_purchase_timestamp,
        'YYYY-MM-DD HH24:MI:SS'
    ) AS purchase_timestamp,

    TO_TIMESTAMP(
        order_approved_at,
        'YYYY-MM-DD HH24:MI:SS'
    ) AS approved_timestamp,

    TO_TIMESTAMP(
        order_delivered_customer_date,
        'YYYY-MM-DD HH24:MI:SS'
    ) AS delivered_timestamp

FROM olist_orders_dataset;
-- ======================================================
-- Query 03 : Clean Payments
-- ======================================================

CREATE OR REPLACE VIEW analysis.clean_payments AS

SELECT

    order_id,

    payment_sequential,

    payment_type,

    payment_installments,

    ROUND(payment_value::numeric,2) AS payment_value

FROM olist_order_payments_dataset;
-- ======================================================
-- Query 04 : Clean Customers
-- ======================================================

CREATE OR REPLACE VIEW analysis.clean_customers AS

SELECT

    customer_id,

    customer_unique_id,

    UPPER(customer_state) AS customer_state,

    INITCAP(customer_city) AS customer_city

FROM olist_customers_dataset;
-- ======================================================
-- Query 05 : Clean Products
-- ======================================================

CREATE OR REPLACE VIEW analysis.clean_products AS

SELECT

    product_id,

    product_category_name,

    product_weight_g,

    product_length_cm,

    product_height_cm,

    product_width_cm

FROM olist_products_dataset;