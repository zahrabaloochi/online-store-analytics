/*
==========================================================
Project     : Online Store Analytics
Phase       : 05 - Common Table Expressions (CTE)
Database    : PostgreSQL
Author      : Zahra

Description:
Advanced SQL Analysis using Common Table Expressions
==========================================================
*/
-- ======================================================
-- Query 01 : VIP Customers
-- ======================================================
-- Business Question:
-- Which customers spent the most money?

WITH customer_spending AS
(
    SELECT
        c.customer_unique_id,
        SUM(pay.payment_value) AS total_spent
    FROM olist_customers_dataset AS c
    INNER JOIN olist_orders_dataset AS o
        ON c.customer_id = o.customer_id
    INNER JOIN olist_order_payments_dataset AS pay
        ON o.order_id = pay.order_id
    GROUP BY c.customer_unique_id
)

SELECT
    customer_unique_id,
    ROUND(total_spent::numeric,2) AS total_spent
FROM customer_spending
ORDER BY total_spent DESC
LIMIT 10;
-- ======================================================
-- Query 02 : Customer Segmentation
-- ======================================================
-- Business Question:
-- Segment customers based on total spending.

WITH customer_spending AS
(
    SELECT
        c.customer_unique_id,
        SUM(pay.payment_value) AS total_spent
    FROM olist_customers_dataset AS c
    INNER JOIN olist_orders_dataset AS o
        ON c.customer_id = o.customer_id
    INNER JOIN olist_order_payments_dataset AS pay
        ON o.order_id = pay.order_id
    GROUP BY c.customer_unique_id
)

SELECT
    customer_unique_id,
    ROUND(total_spent::numeric,2) AS total_spent,

    CASE
        WHEN total_spent >= 1000 THEN 'VIP'
        WHEN total_spent >= 500 THEN 'Loyal'
        ELSE 'Regular'
    END AS customer_segment

FROM customer_spending
ORDER BY total_spent DESC;
-- ======================================================
-- Query 03 : Best Selling Category per State
-- ======================================================
-- Business Question:
-- Which product category sells the most in each state?

WITH state_category_sales AS
(
    SELECT

        c.customer_state,

        p.product_category_name,

        COUNT(*) AS total_sales

    FROM olist_orders_dataset AS o

    INNER JOIN olist_customers_dataset AS c
        ON o.customer_id = c.customer_id

    INNER JOIN olist_order_items_dataset AS oi
        ON o.order_id = oi.order_id

    INNER JOIN olist_products_dataset AS p
        ON oi.product_id = p.product_id

    GROUP BY
        c.customer_state,
        p.product_category_name
)

SELECT *

FROM state_category_sales

ORDER BY
customer_state,
total_sales DESC;
-- ======================================================
-- Query 04 : Monthly Revenue Ranking
-- ======================================================
-- Business Question:
-- Rank months based on total revenue.

WITH monthly_revenue AS
(
    SELECT
        TO_CHAR(
            TO_TIMESTAMP(o.order_purchase_timestamp,'YYYY-MM-DD HH24:MI:SS'),
            'YYYY-MM'
        ) AS order_month,

        SUM(pay.payment_value) AS total_revenue

    FROM olist_orders_dataset AS o

    INNER JOIN olist_order_payments_dataset AS pay
        ON o.order_id = pay.order_id

    GROUP BY order_month
)

SELECT
    order_month,
    ROUND(total_revenue::numeric,2) AS total_revenue
FROM monthly_revenue
ORDER BY total_revenue DESC;
-- ======================================================
-- Query 05 : Best Seller of Each State
-- ======================================================
-- Business Question:
-- Which seller generated the highest revenue in each state?

WITH seller_state_revenue AS
(
    SELECT

        s.seller_state,

        oi.seller_id,

        SUM(oi.price) AS total_revenue

    FROM olist_order_items_dataset AS oi

    INNER JOIN olist_sellers_dataset AS s
        ON oi.seller_id = s.seller_id

    GROUP BY
        s.seller_state,
        oi.seller_id
)

SELECT
    seller_state,
    seller_id,
    ROUND(total_revenue::numeric,2) AS total_revenue
FROM seller_state_revenue
ORDER BY seller_state,total_revenue DESC;
-- ======================================================
-- Query 06 : Top Customers in Each State
-- ======================================================
-- Business Question:
-- Which customers spent the most money in each state?

WITH customer_state_spending AS
(
    SELECT

        c.customer_state,

        c.customer_unique_id,

        SUM(pay.payment_value) AS total_spent

    FROM olist_customers_dataset AS c

    INNER JOIN olist_orders_dataset AS o
        ON c.customer_id = o.customer_id

    INNER JOIN olist_order_payments_dataset AS pay
        ON o.order_id = pay.order_id

    GROUP BY
        c.customer_state,
        c.customer_unique_id
)

SELECT
    customer_state,
    customer_unique_id,
    ROUND(total_spent::numeric,2) AS total_spent
FROM customer_state_spending
ORDER BY customer_state,total_spent DESC;
-- ======================================================
-- Query 07 : Seller Performance Classification
-- ======================================================
-- Business Question:
-- Classify sellers based on total revenue.

WITH seller_revenue AS
(
    SELECT
        seller_id,
        SUM(price) AS total_revenue
    FROM olist_order_items_dataset
    GROUP BY seller_id
)

SELECT
    seller_id,
    ROUND(total_revenue::numeric,2) AS total_revenue,

    CASE
        WHEN total_revenue >= 100000 THEN 'Excellent'
        WHEN total_revenue >= 50000 THEN 'Good'
        WHEN total_revenue >= 10000 THEN 'Average'
        ELSE 'Low'
    END AS performance_level

FROM seller_revenue
ORDER BY total_revenue DESC;
-- ======================================================
-- Query 08 : Product Performance
-- ======================================================
-- Business Question:
-- Evaluate product performance based on sales and revenue.

WITH product_performance AS
(
    SELECT

        oi.product_id,

        COUNT(*) AS total_sales,

        SUM(oi.price) AS total_revenue,

        AVG(oi.price) AS average_price

    FROM olist_order_items_dataset AS oi

    GROUP BY oi.product_id
)

SELECT

    product_id,

    total_sales,

    ROUND(total_revenue::numeric,2) AS total_revenue,

    ROUND(average_price::numeric,2) AS average_price

FROM product_performance

ORDER BY total_revenue DESC

LIMIT 10;
-- ======================================================
-- Query 09 : Customer Lifetime Value
-- ======================================================
-- Business Question:
-- Calculate Customer Lifetime Value (CLV).

WITH customer_value AS
(
    SELECT

        c.customer_unique_id,

        COUNT(DISTINCT o.order_id) AS total_orders,

        SUM(pay.payment_value) AS total_spent

    FROM olist_customers_dataset AS c

    INNER JOIN olist_orders_dataset AS o
        ON c.customer_id = o.customer_id

    INNER JOIN olist_order_payments_dataset AS pay
        ON o.order_id = pay.order_id

    GROUP BY c.customer_unique_id
)

SELECT

    customer_unique_id,

    total_orders,

    ROUND(total_spent::numeric,2) AS lifetime_value

FROM customer_value

ORDER BY lifetime_value DESC

LIMIT 10;
-- ======================================================
-- Query 10 : Repeat Purchase Analysis
-- ======================================================
-- Business Question:
-- Identify customers with repeat purchases.

WITH repeat_customers AS
(
    SELECT

        c.customer_unique_id,

        COUNT(o.order_id) AS total_orders

    FROM olist_customers_dataset AS c

    INNER JOIN olist_orders_dataset AS o
        ON c.customer_id = o.customer_id

    GROUP BY c.customer_unique_id

    HAVING COUNT(o.order_id) > 1
)

SELECT

    customer_unique_id,

    total_orders

FROM repeat_customers

ORDER BY total_orders DESC

LIMIT 20;
-- ======================================================
-- Query 01 : Rank Sellers by Revenue
-- ======================================================
-- Business Question:
-- Rank sellers based on total revenue.

SELECT

    seller_id,

    ROUND(SUM(price)::numeric,2) AS total_revenue,

    RANK() OVER(
        ORDER BY SUM(price) DESC
    ) AS revenue_rank

FROM olist_order_items_dataset

GROUP BY seller_id

ORDER BY revenue_rank;
-- ======================================================
-- Query 02 : Product Category Revenue Ranking
-- ======================================================
-- Business Question:
-- Rank product categories by revenue.

SELECT

    p.product_category_name,

    ROUND(SUM(oi.price)::numeric,2) AS total_revenue,

    DENSE_RANK() OVER(
        ORDER BY SUM(oi.price) DESC
    ) AS revenue_rank

FROM olist_order_items_dataset AS oi

INNER JOIN olist_products_dataset AS p

ON oi.product_id=p.product_id

GROUP BY p.product_category_name

ORDER BY revenue_rank;
-- ======================================================
-- Query 03 : Customer Ranking
-- ======================================================
-- Business Question:
-- Assign a unique ranking to customers based on spending.

SELECT

    c.customer_unique_id,

    ROUND(SUM(pay.payment_value)::numeric,2) AS total_spent,

    ROW_NUMBER() OVER(

        ORDER BY SUM(pay.payment_value) DESC

    ) AS customer_rank

FROM olist_customers_dataset AS c

INNER JOIN olist_orders_dataset AS o

ON c.customer_id=o.customer_id

INNER JOIN olist_order_payments_dataset AS pay

ON o.order_id=pay.order_id

GROUP BY c.customer_unique_id

ORDER BY customer_rank;
-- ======================================================
-- Query 04 : Cumulative Revenue
-- ======================================================
-- Business Question:
-- Calculate cumulative monthly revenue.

SELECT

TO_CHAR(

TO_TIMESTAMP(order_purchase_timestamp,'YYYY-MM-DD HH24:MI:SS'),

'YYYY-MM'

) AS order_month,

ROUND(SUM(pay.payment_value)::numeric,2) AS monthly_revenue,

ROUND(

SUM(SUM(pay.payment_value))

OVER(

ORDER BY TO_CHAR(

TO_TIMESTAMP(order_purchase_timestamp,'YYYY-MM-DD HH24:MI:SS'),

'YYYY-MM'

)

)::numeric,2

) AS cumulative_revenue

FROM olist_orders_dataset AS o

INNER JOIN olist_order_payments_dataset AS pay

ON o.order_id=pay.order_id

GROUP BY order_month

ORDER BY order_month;
-- ======================================================
-- Query 05 : Previous Month Revenue
-- ======================================================
-- Business Question:
-- Compare each month's revenue with the previous month.

WITH monthly_revenue AS
(
    SELECT
        TO_CHAR(
            TO_TIMESTAMP(o.order_purchase_timestamp,'YYYY-MM-DD HH24:MI:SS'),
            'YYYY-MM'
        ) AS order_month,

        SUM(pay.payment_value) AS total_revenue

    FROM olist_orders_dataset AS o

    INNER JOIN olist_order_payments_dataset AS pay
        ON o.order_id = pay.order_id

    GROUP BY order_month
)

SELECT

    order_month,

    ROUND(total_revenue::numeric,2) AS total_revenue,

    ROUND(
        LAG(total_revenue)
        OVER(ORDER BY order_month)::numeric,
        2
    ) AS previous_month_revenue

FROM monthly_revenue;
-- ======================================================
-- Query 06 : Next Month Revenue
-- ======================================================
-- Business Question:
-- Compare each month's revenue with the next month.

WITH monthly_revenue AS
(
    SELECT
        TO_CHAR(
            TO_TIMESTAMP(o.order_purchase_timestamp,'YYYY-MM-DD HH24:MI:SS'),
            'YYYY-MM'
        ) AS order_month,

        SUM(pay.payment_value) AS total_revenue

    FROM olist_orders_dataset AS o

    INNER JOIN olist_order_payments_dataset AS pay
        ON o.order_id = pay.order_id

    GROUP BY order_month
)

SELECT

    order_month,

    ROUND(total_revenue::numeric,2) AS total_revenue,

    ROUND(
        LEAD(total_revenue)
        OVER(ORDER BY order_month)::numeric,
        2
    ) AS next_month_revenue

FROM monthly_revenue;
-- ======================================================
-- Query 07 : Seller Revenue Quartiles
-- ======================================================
-- Business Question:
-- Divide sellers into four revenue groups.

SELECT

    seller_id,

    ROUND(SUM(price)::numeric,2) AS total_revenue,

    NTILE(4)
    OVER(
        ORDER BY SUM(price) DESC
    ) AS revenue_quartile

FROM olist_order_items_dataset

GROUP BY seller_id

ORDER BY total_revenue DESC;
-- ======================================================
-- Query 08 : Seller Percentile Ranking
-- ======================================================
-- Business Question:
-- Calculate each seller's percentile based on revenue.

SELECT

    seller_id,

    ROUND(SUM(price)::numeric,2) AS total_revenue,

    ROUND(
        PERCENT_RANK()
        OVER(
            ORDER BY SUM(price)
        )::numeric,
        4
    ) AS percent_rank

FROM olist_order_items_dataset

GROUP BY seller_id;
-- ======================================================
-- Query 09 : Seller Cumulative Distribution
-- ======================================================
-- Business Question:
-- Calculate cumulative revenue distribution of sellers.

SELECT

    seller_id,

    ROUND(SUM(price)::numeric,2) AS total_revenue,

    ROUND(
        CUME_DIST()
        OVER(
            ORDER BY SUM(price)
        )::numeric,
        4
    ) AS cumulative_distribution

FROM olist_order_items_dataset

GROUP BY seller_id;
-- ======================================================
-- Query 10 : Three-Month Moving Average Revenue
-- ======================================================
-- Business Question:
-- Calculate the 3-month moving average of revenue.

WITH monthly_revenue AS
(
    SELECT

        TO_CHAR(
            TO_TIMESTAMP(o.order_purchase_timestamp,'YYYY-MM-DD HH24:MI:SS'),
            'YYYY-MM'
        ) AS order_month,

        SUM(pay.payment_value) AS total_revenue

    FROM olist_orders_dataset AS o

    INNER JOIN olist_order_payments_dataset AS pay

        ON o.order_id = pay.order_id

    GROUP BY order_month
)

SELECT

    order_month,

    ROUND(total_revenue::numeric,2) AS total_revenue,

    ROUND(

        AVG(total_revenue)

        OVER(

            ORDER BY order_month

            ROWS BETWEEN 2 PRECEDING AND CURRENT ROW

        )::numeric,

        2

    ) AS moving_average

FROM monthly_revenue;