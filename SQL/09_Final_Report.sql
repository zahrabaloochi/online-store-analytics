/*
==========================================================
Project : Online Store Analytics

Phase : 09 - Final SQL Report

Database : PostgreSQL

Author : Zahra

Description :
Executive SQL report presenting the most important
business KPIs extracted from the Olist E-commerce
Database.

==========================================================
*/
/*
==========================================================
Business Scenario

The management team requires a high-level business
report that summarizes the company's overall
performance.

This report provides key performance indicators (KPIs)
related to customers, sales, sellers, products,
payments and order fulfillment.

The results of this report will support business
decision-making and will also be used as the primary
data source for Python analysis and Power BI dashboards.

==========================================================
*/
-- ======================================================
-- Section 01 : Executive KPIs
-- ======================================================

/*
Business Question:
What is the overall business performance of the company?

Purpose:
Provide a high-level overview of the company's key
performance indicators (KPIs), including customers,
orders, products, sellers, revenue and average order value.

Expected Insight:
Offer a quick executive summary that supports
strategic decision-making and serves as the starting
point for detailed business analysis.
*/

SELECT
    (SELECT COUNT(*) FROM olist_orders_dataset) AS total_orders,

    (SELECT COUNT(DISTINCT customer_unique_id)
     FROM olist_customers_dataset) AS total_customers,

    (SELECT COUNT(DISTINCT seller_id)
     FROM olist_sellers_dataset) AS total_sellers,

    (SELECT COUNT(DISTINCT product_id)
     FROM olist_products_dataset) AS total_products,

    (
        SELECT ROUND(SUM(payment_value)::numeric,2)
        FROM olist_order_payments_dataset
    ) AS total_revenue,

    (
        SELECT ROUND(AVG(payment_value)::numeric,2)
        FROM olist_order_payments_dataset
    ) AS average_order_value;

-- ======================================================
-- Section 02 : Customer KPIs
-- ======================================================

/*
Business Question:
How is the customer base distributed across Brazil?

Purpose:
Identify the number of customers in each state.

Expected Insight:
Understand where the company's largest customer markets are located.
*/

SELECT
    customer_state,
    COUNT(DISTINCT customer_unique_id) AS total_customers
FROM olist_customers_dataset
GROUP BY customer_state
ORDER BY total_customers DESC;
-- ======================================================
-- Section 03 : Sales Performance
-- ======================================================

/*
Business Question:
How many orders were placed each month?

Purpose:
Analyze monthly sales trends.

Expected Insight:
Identify seasonal patterns and business growth over time.
*/

SELECT
    DATE_TRUNC(
        'month',
        TO_TIMESTAMP(order_purchase_timestamp, 'YYYY-MM-DD HH24:MI:SS')
    )::date AS order_month,

    COUNT(order_id) AS total_orders

FROM olist_orders_dataset

GROUP BY order_month

ORDER BY order_month;
-- ======================================================
-- Section 04 : Product Performance
-- ======================================================

/*
Business Question:
Which product categories generate the highest sales volume?

Purpose:
Identify the best-selling product categories.

Expected Insight:
Recognize the categories driving the business.
*/

SELECT
    t.product_category_name_english,
    COUNT(oi.order_id) AS total_items_sold
FROM olist_order_items_dataset oi
JOIN olist_products_dataset p
    ON oi.product_id = p.product_id
JOIN product_category_name_translation t
    ON p.product_category_name = t.product_category_name
GROUP BY t.product_category_name_english
ORDER BY total_items_sold DESC
LIMIT 10;
-- ======================================================
-- Section 05 : Seller Performance
-- ======================================================

/*
Business Question:
Which sellers generated the highest revenue?

Purpose:
Rank sellers based on total sales.

Expected Insight:
Identify top-performing sellers.
*/

SELECT
    seller_id,
    ROUND(SUM(price)::numeric,2) AS total_sales
FROM olist_order_items_dataset
GROUP BY seller_id
ORDER BY total_sales DESC
LIMIT 10;
-- ======================================================
-- Section 06 : Payment Analysis
-- ======================================================

/*
Business Question:
Which payment methods are most frequently used?

Purpose:
Analyze customer payment preferences.

Expected Insight:
Determine the dominant payment methods.
*/

SELECT
    payment_type,
    COUNT(*) AS total_payments,
    ROUND(SUM(payment_value)::numeric,2) AS total_value
FROM olist_order_payments_dataset
GROUP BY payment_type
ORDER BY total_value DESC;
-- ======================================================
-- Section 07 : Delivery Performance
-- ======================================================

/*
Business Question:
How are orders distributed by status?

Purpose:
Evaluate operational performance.

Expected Insight:
Measure the percentage of delivered, canceled and other order statuses.
*/

SELECT
    order_status,
    COUNT(*) AS total_orders
FROM olist_orders_dataset
GROUP BY order_status
ORDER BY total_orders DESC;
-- ======================================================
-- Section 08 : Customer Satisfaction
-- ======================================================

/*

Business Question:
How satisfied are customers with their purchases?

Purpose:
Analyze customer review scores to evaluate overall
customer satisfaction.

Expected Insight:
Identify the average customer rating and understand
the distribution of review scores.
*/

SELECT
    review_score,
    COUNT(*) AS total_reviews,
    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (),2
    ) AS percentage
FROM olist_order_reviews_dataset
GROUP BY review_score
ORDER BY review_score DESC;
-- ======================================================
-- Section 09 : Executive Business Insights
-- ======================================================

/*

Business Question:
What are the most important business insights extracted
from the SQL analysis?

Purpose:
Summarize the most valuable findings obtained during
the project and support management decision-making.

Expected Insight:
Present concise, data-driven business insights based
on the SQL analysis.

======================================================

Business Insights

1.
The company processed 99,441 orders, serving
96,096 unique customers through a network of
3,095 sellers and offering 32,951 products.

------------------------------------------------------

2.
Sales activity experienced significant growth during
2017 and reached its peak in November 2017 with
7,544 orders, indicating a strong seasonal demand
towards the end of the year.

------------------------------------------------------

3.
The "bed_bath_table" category recorded the highest
sales volume with 11,115 items sold, followed by
"health_beauty" and "sports_leisure", highlighting
these categories as the company's primary revenue
drivers.

------------------------------------------------------

4.
Seller 4869f7a5dfa277a7dca6462dcf3b52b2 generated the
highest revenue, totaling 229,474.00, demonstrating
exceptional sales performance.

------------------------------------------------------

5.
Credit Card is the dominant payment method,
representing approximately 73.6% of all payments
(76,795 transactions), while Boleto ranks as the
second most frequently used payment option.

------------------------------------------------------

6.
Customer satisfaction is positive, with approximately
57.8% of reviews receiving the maximum rating of
5 stars. In addition, more than 77% of customers
gave ratings of 4 or 5 stars, indicating an overall
satisfactory shopping experience.

------------------------------------------------------

7.
Operational performance is strong, as approximately
97.1% of all orders were successfully delivered,
while only a small percentage were cancelled or
remained unavailable.

======================================================
*/
-- ======================================================
-- Section 10 : Strategic Recommendations
-- ======================================================

/*

Business Question:
Based on the analytical findings, what actions should
management consider?

Purpose:
Provide practical recommendations supported by data.

Expected Insight:
Transform analytical results into actionable business
strategies.

======================================================

Strategic Recommendations

1.
Increase inventory and marketing investment for the
highest-performing categories such as Bed Bath Table,
Health Beauty and Sports Leisure to maximize revenue.

------------------------------------------------------

2.
Continue strengthening the business presence in
São Paulo (SP), while expanding marketing campaigns
in states with lower customer penetration to increase
market coverage.

------------------------------------------------------

3.
Establish loyalty and retention programs to encourage
repeat purchases and improve Customer Lifetime Value
(CLV).

------------------------------------------------------

4.
Analyze the operational strategies of the top-selling
sellers and apply their best practices across the
seller network.

------------------------------------------------------

5.
Although customer satisfaction is high, focus on
improving the experience of customers who provided
ratings below four stars by reducing delivery issues
and enhancing after-sales support.

------------------------------------------------------

6.
Maintain and optimize Credit Card payment services,
while encouraging the adoption of alternative payment
methods to reduce dependency on a single payment type.

------------------------------------------------------

7.
Leverage these KPIs in interactive Power BI dashboards
to enable continuous monitoring and support
data-driven strategic decision-making.

======================================================
*/
-- ======================================================
-- Next Phase
-- ======================================================

/*
The SQL analysis has been completed successfully.

The extracted KPIs and business insights will be used
in the following phases:

• Python Exploratory Data Analysis (EDA)

• Feature Engineering

• Power BI Dashboard Development

• Final Business Presentation

==========================================================
End of SQL Project
==========================================================
*/