# Phase 06 – Window Functions

---

## 1. Objective

The objective of this phase was to apply SQL Window Functions to perform advanced analytical calculations while preserving row-level details. Unlike aggregate functions, Window Functions enable ranking, cumulative calculations, moving averages, and comparisons without collapsing the dataset.

---

## 2. Business Scenario

Modern business analytics often requires comparing records within groups, identifying rankings, measuring trends over time, and calculating running totals.

Traditional SQL aggregation is not sufficient for these tasks because it reduces data granularity. Window Functions provide an efficient solution for advanced analytical reporting while maintaining complete row-level information.

This phase focuses on applying Window Functions to customer, seller, sales, and product analyses.

---

## 3. Dataset Overview

The following datasets were used during this phase:

- Customers
- Orders
- Order Items
- Products
- Sellers
- Payments

These datasets were analyzed using SQL Window Functions to generate advanced business insights.

---

## 4. Tasks Performed

The following analytical tasks were completed:

### Customer Analysis

- Ranked customers based on total spending.
- Compared customer purchasing behavior.

### Seller Analysis

- Ranked sellers by total revenue.
- Compared seller performance using revenue rankings.

### Sales Trend Analysis

- Calculated cumulative monthly revenue.
- Measured month-over-month revenue growth.
- Compared monthly sales performance.

### Product Analysis

- Ranked product categories by revenue.
- Calculated cumulative category revenue.
- Compared category performance.

### Revenue Analysis

- Calculated running totals.
- Compared current and previous periods using analytical functions.

---

## 5. SQL Techniques Used

The following SQL concepts were applied:

- Window Functions
- ROW_NUMBER()
- RANK()
- DENSE_RANK()
- LAG()
- SUM() OVER()
- PARTITION BY
- ORDER BY
- Common Table Expressions (CTEs)
- INNER JOIN
- GROUP BY
- Aggregate Functions
- ROUND()
- TO_TIMESTAMP()
- TO_CHAR()

---

## 6. Key Findings

The Window Function analysis revealed several important findings:

- Customer spending is highly concentrated among a small number of customers.
- Seller revenue varies significantly across the marketplace.
- Monthly revenue follows a clear upward trend with seasonal fluctuations.
- Product categories contribute unevenly to overall revenue.
- Running totals and ranking analyses provide a clearer understanding of long-term business performance.

---

## 7. Business Insights

Window Functions significantly improve analytical capabilities by enabling row-level comparisons without losing detail.

Using ranking functions, cumulative calculations, and period-over-period comparisons, this phase provides deeper insights into customer behavior, seller performance, product popularity, and revenue growth.

These analytical techniques are widely used in Business Intelligence, financial reporting, and executive dashboards.

---

## 8. Challenges

Several analytical challenges were encountered during this phase:

- Understanding the differences between ROW_NUMBER(), RANK(), and DENSE_RANK().
- Applying PARTITION BY correctly for grouped analysis.
- Performing cumulative calculations while preserving row-level information.
- Calculating period-over-period changes using LAG().
- Organizing advanced analytical queries for readability.

These challenges were successfully addressed through structured SQL query design and careful use of Window Functions.

---

## 9. Project Statistics

**Number of SQL Queries:** 10

**Main Tables Used:**

- Customers
- Orders
- Order Items
- Products
- Sellers
- Payments

**Main SQL Concepts:**

- Window Functions
- ROW_NUMBER()
- RANK()
- DENSE_RANK()
- LAG()
- SUM() OVER()
- PARTITION BY
- ORDER BY
- CTEs
- Aggregate Functions
- TO_TIMESTAMP()
- TO_CHAR()

**Difficulty Level:**

Advanced

---

## 10. Conclusion

Phase 06 introduced one of the most powerful features of SQL for analytical reporting.

By leveraging Window Functions, complex business analyses such as ranking, cumulative calculations, and trend analysis were implemented efficiently while maintaining row-level detail. These techniques enhance both query performance and analytical depth, making them essential for professional data analytics projects.

---

## 11. Next Phase

The next phase focuses on SQL Views.

Views will be created to simplify complex analytical queries, improve reusability, and prepare structured datasets for reporting tools such as Power BI.