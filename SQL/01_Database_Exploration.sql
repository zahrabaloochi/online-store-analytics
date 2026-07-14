## Header

======================================================
Project         : Online Store Analytics
Phase           : 01 - Database Exploration
Database        : PostgreSQL
Author          : Zahra

Description:
Explore the database before analysis.

======================================================
## Business Scenario

The company has provided a relational database
containing customer, order, payment, product,
seller, review and geolocation data.

Before performing any business analysis,
the Data Analyst needs to understand the
database structure, available tables,
columns and data distribution.

Objectives:

• Explore all tables.
• Understand table relationships.
• Inspect available columns.
• Identify missing values.
• Prepare the database for further analysis.

======================================================
## SQL Queries
------------------------------------------------------
-- Query 01
-- Title            : Preview Customer Table
-- Business Question: What information does the customer table contain?
-- Purpose          : Display all customer records.
-- Expected Insight : Understand the table structure.
------------------------------------------------------

SELECT *
FROM olist_customers_dataset;

------------------------------------------------------
-- Query 02
-- Title            : Preview First 10 Rows
-- Business Question: What do the first records look like?
-- Purpose          : Display only the first 10 rows.
-- Expected Insight : Quick inspection of customer data.
------------------------------------------------------

SELECT *
FROM olist_customers_dataset
LIMIT 10;

------------------------------------------------------
-- Query 03
-- Title            : Display Customer Location
-- Business Question: Which location columns exist?
-- Purpose          : Display city and state.
-- Expected Insight : Understand customer location information.
------------------------------------------------------

SELECT
    customer_city,
    customer_state
FROM olist_customers_dataset
LIMIT 10;

------------------------------------------------------
-- Query 04
-- Title            : Count Total Records
-- Business Question: How many customer records exist?
-- Purpose          : Count all records.
-- Expected Insight : Determine dataset size.
------------------------------------------------------

SELECT COUNT(*)
FROM olist_customers_dataset;

------------------------------------------------------
-- Query 05
-- Title            : Count Unique Customers
-- Business Question: How many unique customers exist?
-- Purpose          : Count distinct customer_unique_id.
-- Expected Insight : Compare unique customers with total records.
------------------------------------------------------

SELECT COUNT(DISTINCT customer_unique_id)
FROM olist_customers_dataset;

------------------------------------------------------
-- Query 06
-- Title            : Count Unique Cities
-- Business Question: How many cities exist?
-- Purpose          : Count distinct cities.
-- Expected Insight : Measure geographical coverage.
------------------------------------------------------

SELECT COUNT(DISTINCT customer_city)
FROM olist_customers_dataset;

------------------------------------------------------
-- Query 07
-- Title            : Count Unique States
-- Business Question: How many states exist?
-- Purpose          : Count distinct states.
-- Expected Insight : Identify regional coverage.
------------------------------------------------------

SELECT COUNT(DISTINCT customer_state)
FROM olist_customers_dataset;

------------------------------------------------------
-- Query 08
-- Title            : Sort by City (Ascending)
-- Business Question: How are customers ordered alphabetically?
-- Purpose          : Sort cities A-Z.
-- Expected Insight : Easier browsing of customer locations.
------------------------------------------------------

SELECT *
FROM olist_customers_dataset
ORDER BY customer_city;

------------------------------------------------------
-- Query 09
-- Title            : Sort by City (Descending)
-- Business Question: How are customers ordered in reverse?
-- Purpose          : Sort cities Z-A.
-- Expected Insight : Reverse alphabetical ordering.
------------------------------------------------------

SELECT *
FROM olist_customers_dataset
ORDER BY customer_city DESC;

------------------------------------------------------
-- Query 10
-- Title            : Customers in SP
-- Business Question: Which customers are located in São Paulo state?
-- Purpose          : Filter state SP.
-- Expected Insight : View customers from the largest market.
------------------------------------------------------

SELECT *
FROM olist_customers_dataset
WHERE customer_state = 'SP';

------------------------------------------------------
-- Query 11
-- Title            : Customers in São Paulo City
-- Business Question: Which customers live in São Paulo city?
-- Purpose          : Filter by state and city.
-- Expected Insight : Analyze customers in the capital city.
------------------------------------------------------

SELECT *
FROM olist_customers_dataset
WHERE customer_state='SP'
AND customer_city='sao paulo';

------------------------------------------------------
-- Query 12
-- Title            : Customers in SP, RJ and MG
-- Business Question: Which customers belong to the main states?
-- Purpose          : Filter multiple states.
-- Expected Insight : Analyze major markets.
------------------------------------------------------

SELECT *
FROM olist_customers_dataset
WHERE customer_state IN ('SP','RJ','MG');

------------------------------------------------------
-- Query 13
-- Title            : Cities Starting with "S"
-- Business Question: Which cities start with S?
-- Purpose          : Search using LIKE.
-- Expected Insight : Practice pattern matching.
------------------------------------------------------

SELECT *
FROM olist_customers_dataset
WHERE customer_city LIKE 's%';

------------------------------------------------------
-- Query 14
-- Title            : Cities Containing "rio"
-- Business Question: Which cities contain the word rio?
-- Purpose          : Pattern search.
-- Expected Insight : Find cities containing "rio".
------------------------------------------------------

SELECT *
FROM olist_customers_dataset
WHERE customer_city LIKE '%rio%';

------------------------------------------------------
-- Query 15
-- Title            : Check NULL Values in City
-- Business Question: Are there missing cities?
-- Purpose          : Detect NULL values.
-- Expected Insight : Evaluate data completeness.
------------------------------------------------------

SELECT *
FROM olist_customers_dataset
WHERE customer_city IS NULL;

------------------------------------------------------
-- Query 16
-- Title            : Check NULL Values in State
-- Business Question: Are there missing states?
-- Purpose          : Detect NULL values.
-- Expected Insight : Evaluate data completeness.
------------------------------------------------------

SELECT *
FROM olist_customers_dataset
WHERE customer_state IS NULL;

------------------------------------------------------
-- Query 17
-- Title            : Check NULL Values in ZIP Code
-- Business Question: Are ZIP Codes missing?
-- Purpose          : Detect NULL values.
-- Expected Insight : Evaluate postal code completeness.
------------------------------------------------------

SELECT *
FROM olist_customers_dataset
WHERE customer_zip_code_prefix IS NULL;

------------------------------------------------------
-- Query 18
-- Title            : Preview Orders Table
------------------------------------------------------

SELECT *
FROM olist_orders_dataset
LIMIT 10;

------------------------------------------------------
-- Query 19
-- Title            : Preview Order Items Table
------------------------------------------------------

SELECT *
FROM olist_order_items_dataset
LIMIT 10;

------------------------------------------------------
-- Query 20
-- Title            : Preview Products Table
------------------------------------------------------

SELECT *
FROM olist_products_dataset
LIMIT 10;

------------------------------------------------------
-- Query 21
-- Title            : Preview Payments Table
------------------------------------------------------

SELECT *
FROM olist_order_payments_dataset
LIMIT 10;

------------------------------------------------------
-- Query 22
-- Title            : Preview Reviews Table
------------------------------------------------------

SELECT *
FROM olist_order_reviews_dataset
LIMIT 10;

------------------------------------------------------
-- Query 23
-- Title            : Preview Sellers Table
------------------------------------------------------

SELECT *
FROM olist_sellers_dataset
LIMIT 10;

------------------------------------------------------
-- Query 24
-- Title            : Preview Geolocation Table
------------------------------------------------------

SELECT *
FROM olist_geolocation_dataset
LIMIT 10;

------------------------------------------------------
-- Query 25
-- Title            : Preview Category Translation Table
------------------------------------------------------

SELECT *
FROM product_category_name_translation
LIMIT 10;

======================================================
## Business Findings

1. The customer table contains 99,441 records.

2. There are 96,096 unique customers.

3. Customers are distributed across 4,119 unique cities
   and all 27 Brazilian states.

4. No NULL values were found in the customer_city,
   customer_state, or customer_zip_code_prefix columns.

5. The database contains separate tables for customers,
   orders, products, payments, reviews, sellers,
   geolocation, and category translations, indicating
   a well-structured relational database.

======================================================
## Next Phase

Phase 02 – Data Quality Assessment

Objectives

• Check duplicate records

• Check missing values

• Validate data types

• Identify inconsistent values

======================================================

# Phase Summary

## Key Findings

- The customer table contains **99,441 records**.
- There are **96,096 unique customers**.
- Customers are located in **4,119 cities** across **27 Brazilian states**.
- No missing values were found in the main customer location columns.
- The database follows a relational structure with separate tables for customers, orders, products, payments, reviews, sellers, geolocation, and category translations.

---

# Conclusion

The database exploration phase provided a clear understanding of the dataset structure and confirmed that the customer data is suitable for further analysis.

The next phase will focus on assessing data quality by identifying duplicate records, missing values, incorrect data types, and other potential data issues before starting business analysis.
