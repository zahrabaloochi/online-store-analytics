# Phase 08 – Data Preparation

---

## 1. Objective

The objective of this phase was to prepare clean and standardized datasets for analysis, reporting, and Business Intelligence applications.

Instead of querying raw transactional tables directly, cleaned Views were created to improve data consistency, simplify future SQL queries, and provide a reliable foundation for dashboard development.

---

## 2. Business Scenario

Raw operational data is often not suitable for direct analytical use.

Before building dashboards or performing advanced analytics, the data should be standardized, formatted, and organized into reusable analytical structures.

This phase focuses on creating a dedicated analytical layer by cleaning and transforming the original datasets while preserving the raw source data.

---

## 3. Dataset Overview

The following datasets were prepared for analytical use:

- Orders
- Customers
- Payments
- Products

A dedicated schema named **analysis** was created to store cleaned business views without modifying the original database tables.

---

## 4. Tasks Performed

The following preparation tasks were completed:

### Database Preparation

- Created a dedicated analysis schema.
- Organized analytical objects separately from raw data.

### Orders Preparation

- Converted text-based timestamps into PostgreSQL TIMESTAMP format.
- Standardized order date fields.
- Prepared order information for time-series analysis.

### Payments Preparation

- Standardized payment values.
- Rounded monetary values for reporting consistency.
- Prepared payment information for KPI calculations.

### Customer Preparation

- Standardized customer state abbreviations.
- Formatted customer city names.
- Improved consistency of location information.

### Product Preparation

- Selected relevant product attributes.
- Prepared product dimensions for future analysis.
- Simplified product information for reporting.

---

## 5. SQL Techniques Used

The following SQL concepts were applied:

- CREATE SCHEMA
- CREATE VIEW
- TO_TIMESTAMP()
- ROUND()
- UPPER()
- INITCAP()

---

## 6. Key Findings

The data preparation process produced several important improvements:

- Date fields were converted into proper TIMESTAMP values.
- Customer location data became more consistent.
- Monetary values were standardized.
- Analytical datasets were separated from raw operational tables.
- The database structure became more suitable for reporting and dashboard development.

---

## 7. Business Insights

Data preparation is a critical stage in every analytical project.

Creating standardized analytical datasets improves data quality, reduces repetitive transformations, and ensures consistent reporting across Business Intelligence platforms.

The dedicated analysis schema also protects raw operational data while providing clean datasets for future analytical work.

---

## 8. Challenges

Several technical challenges were encountered during this phase:

- Converting string-based date fields into PostgreSQL timestamps.
- Standardizing textual information without altering source data.
- Organizing cleaned datasets separately from operational tables.
- Designing reusable analytical Views for future reporting.

These challenges were successfully addressed through SQL transformation functions and database Views.

---

## 9. Project Statistics

**Number of SQL Queries:** 5

**Objects Created:**

- 1 Schema
- 4 Analytical Views

**Main Tables Used:**

- Orders
- Customers
- Payments
- Products

**Main SQL Concepts:**

- CREATE SCHEMA
- CREATE VIEW
- TO_TIMESTAMP
- ROUND
- UPPER
- INITCAP

**Difficulty Level:**

Intermediate

---

## 10. Conclusion

Phase 08 established the analytical foundation of the project by creating a dedicated data preparation layer.

Instead of modifying the original transactional tables, clean and standardized Views were created to improve data quality, simplify reporting, and support future Business Intelligence development.

This phase completes the SQL implementation and prepares the database for dashboard visualization and executive reporting.

---

## 11. Next Phase

The next stage is the Final Project Report.

All analyses, business findings, KPIs, and SQL techniques developed throughout the project will be consolidated into a comprehensive executive report that summarizes the entire Online Store Analytics project.