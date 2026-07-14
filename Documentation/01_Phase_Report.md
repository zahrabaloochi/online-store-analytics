# Phase 01 – Database Exploration

---

## 1. Objective

The objective of this phase was to gain a comprehensive understanding of the Olist e-commerce database before starting any analytical tasks. This included exploring the database structure, identifying available tables, examining their contents, and understanding the key attributes required for future analysis.

---

## 2. Business Scenario

Before performing business analysis, it is essential to understand the available data.

The Olist database contains multiple normalized tables representing different aspects of an e-commerce platform, including customers, orders, products, sellers, payments, reviews, and geographical information.

This phase focused on exploring these datasets to ensure a clear understanding of the database structure and identify potential analytical opportunities.

---

## 3. Dataset Overview

The following datasets were explored:

- Customers
- Orders
- Order Items
- Products
- Sellers
- Payments
- Reviews
- Geolocation
- Product Category Translation

Each table was inspected to understand its structure, columns, and business meaning.

---

## 4. Tasks Performed

The following exploratory tasks were completed:

- Examined all available tables.
- Reviewed table structures.
- Identified important columns.
- Explored sample records.
- Counted total records.
- Counted distinct customers.
- Counted cities and states.
- Explored customer geographical distribution.
- Filtered records using WHERE conditions.
- Practiced sorting and searching techniques.
- Checked for NULL values in important columns.

---

## 5. SQL Techniques Used

The following SQL concepts were used:

- SELECT
- LIMIT
- WHERE
- ORDER BY
- COUNT()
- COUNT(DISTINCT)
- LIKE
- IN
- IS NULL

---

## 6. Key Findings

Several important observations were made during this phase:

- The database contains multiple normalized business tables.
- Customer information is geographically distributed across Brazil.
- Most analytical tasks will require combining multiple tables.
- Customer location data appears complete and suitable for geographic analysis.
- The dataset contains sufficient information for sales, customer, seller, and product analytics.

---

## 7. Business Insights

Database exploration is a critical first step in every analytical project.

Understanding the available data before writing complex SQL queries reduces analytical errors and improves query design. This phase established the foundation required for the remaining stages of the project.

---

## 8. Challenges

Several challenges were encountered:

- Understanding the relationships between multiple datasets.
- Identifying the purpose of each table.
- Interpreting unfamiliar column names.
- Recognizing which fields would be useful for future business analysis.

These challenges were resolved through systematic exploration of every dataset.

---

## 9. Project Statistics

**Number of SQL Queries:** 28

**Main Tables Used:**

- Customers
- Orders
- Order Items
- Products
- Sellers
- Payments
- Reviews
- Geolocation
- Product Category Translation

**Main SQL Concepts:**

- SELECT
- WHERE
- ORDER BY
- COUNT
- DISTINCT
- LIMIT
- LIKE
- IS NULL

**Difficulty Level:**

Beginner

---

## 10. Conclusion

Phase 01 established a solid understanding of the Olist database and prepared the foundation for all subsequent analytical work.

The knowledge gained during this phase significantly simplified the design of future SQL queries and business analyses.

---

## 11. Next Phase

The next phase focuses on evaluating data quality.

Data validation techniques such as checking for missing values, duplicate records, and inconsistent data will be performed before starting advanced SQL analysis.