# Phase 02 – Data Quality Assessment

---

## 1. Objective

The objective of this phase was to evaluate the quality of the Olist e-commerce dataset before performing advanced business analysis. Ensuring high-quality data is a fundamental step in every data analytics project because inaccurate or incomplete data can lead to misleading business insights.

---

## 2. Business Scenario

Business decisions should always be based on reliable and trustworthy data.

Before building analytical models or answering business questions, it is necessary to examine the dataset for potential data quality issues such as missing values, duplicate records, inconsistent information, and invalid data.

This phase focused on validating the integrity of the database to ensure that future analyses would be based on accurate and consistent information.

---

## 3. Dataset Overview

The following datasets were assessed:

- Customers
- Orders
- Order Items
- Products
- Sellers
- Payments
- Reviews
- Geolocation
- Product Category Translation

Each dataset was individually inspected to identify potential data quality problems.

---

## 4. Tasks Performed

The following data quality checks were completed:

- Checked total number of records.
- Identified duplicate records.
- Examined missing values.
- Reviewed NULL values in important columns.
- Evaluated uniqueness of primary identifiers.
- Verified consistency of categorical variables.
- Investigated potential data integrity issues.
- Prepared clean datasets for further business analysis.

---

## 5. SQL Techniques Used

The following SQL concepts were applied:

- COUNT()
- COUNT(DISTINCT)
- GROUP BY
- HAVING
- IS NULL
- CASE
- Aggregate Functions
- ORDER BY

---

## 6. Key Findings

The data quality assessment produced several important observations:

- Most primary identifiers are unique and reliable.
- The majority of datasets contain complete business information.
- Missing values exist in a limited number of optional attributes.
- Duplicate records are minimal and do not significantly impact business analysis.
- Overall data quality is suitable for analytical reporting.

---

## 7. Business Insights

Data quality directly affects the accuracy of business decisions.

Performing quality checks before analysis minimizes analytical errors and increases confidence in the generated insights. The results of this phase confirmed that the Olist dataset is sufficiently clean for advanced SQL analysis and dashboard development.

---

## 8. Challenges

Several challenges were encountered during this phase:

- Identifying which missing values represent actual data quality issues.
- Distinguishing between optional and mandatory fields.
- Verifying uniqueness across multiple datasets.
- Ensuring consistency before joining tables in later phases.

These challenges were addressed through systematic validation using SQL queries.

---

## 9. Project Statistics

**Number of SQL Queries:** *(Update with the final number in your SQL file.)*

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

- COUNT
- DISTINCT
- GROUP BY
- HAVING
- IS NULL
- Aggregate Functions

**Difficulty Level:**

Beginner to Intermediate

---

## 10. Conclusion

Phase 02 ensured that the database met the quality standards required for business analytics.

By validating data completeness, uniqueness, and consistency, this phase established a reliable foundation for the analytical tasks performed in the subsequent phases.

---

## 11. Next Phase

The next phase focuses on SQL JOIN operations.

Multiple business tables will be connected to reconstruct the complete business workflow and enable comprehensive customer, product, seller, payment, and sales analysis.