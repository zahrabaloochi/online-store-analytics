# Phase 07 – SQL Views

---

## 1. Objective

The objective of this phase was to create reusable SQL Views that simplify complex analytical queries and provide structured datasets for reporting and Business Intelligence (BI) tools.

By encapsulating frequently used business logic into database views, repetitive SQL code was eliminated, improving query readability, maintainability, and efficiency.

---

## 2. Business Scenario

Business Intelligence platforms such as Power BI require clean and reusable datasets rather than complex SQL queries.

Instead of rewriting multiple JOINs and aggregation queries for every report, SQL Views provide a reusable data layer that can be accessed directly by analysts and dashboard developers.

This phase focused on building business-ready Views that summarize sales, customers, products, sellers, monthly performance, and payment information.

---

## 3. Dataset Overview

The following datasets were used to create analytical Views:

- Customers
- Orders
- Order Items
- Products
- Sellers
- Payments

These datasets were combined into reusable business summaries for reporting purposes.

---

## 4. Tasks Performed

The following Views were created:

### Sales Summary

- Created a reusable sales summary view.
- Calculated total payment for each order.
- Included customer information and order status.

### Customer Summary

- Calculated total customer spending.
- Counted customer orders.
- Included customer location information.

### Product Summary

- Calculated product sales volume.
- Calculated product revenue.
- Measured average product price.
- Included product category information.

### Seller Summary

- Calculated seller revenue.
- Counted completed orders.
- Calculated average order value.
- Included seller state information.

### Monthly Sales Summary

- Calculated monthly revenue.
- Counted monthly orders.
- Prepared monthly business KPIs.

### Payment Summary

- Calculated revenue by payment method.
- Counted payment transactions.
- Calculated average payment amount.

---

## 5. SQL Techniques Used

The following SQL concepts were applied:

- CREATE VIEW
- DROP VIEW
- Common Table Expressions (CTEs)
- INNER JOIN
- GROUP BY
- Aggregate Functions
- COUNT()
- SUM()
- AVG()
- ROUND()
- TO_TIMESTAMP()
- TO_CHAR()

---

## 6. Key Findings

The created Views provide several analytical advantages:

- Frequently used business calculations are centralized.
- Complex JOIN operations no longer need to be repeated.
- Reporting queries become significantly shorter and easier to maintain.
- Business KPIs are standardized across reports.
- Power BI can directly consume prepared business datasets.

---

## 7. Business Insights

Creating SQL Views introduces an additional semantic layer between raw transactional data and reporting tools.

Instead of exposing complex database structures to dashboard developers, reusable Views provide clean, business-oriented datasets that improve consistency, reduce development time, and minimize analytical errors.

These Views establish a scalable foundation for Business Intelligence reporting and future analytical projects.

---

## 8. Challenges

Several technical challenges were encountered during this phase:

- Designing reusable Views without introducing redundant calculations.
- Choosing the appropriate level of aggregation.
- Maintaining data consistency across multiple Views.
- Ensuring Views remain efficient for reporting purposes.
- Organizing business logic into reusable database objects.

These challenges were successfully addressed through careful View design and standardized SQL practices.

---

## 9. Project Statistics

**Number of SQL Views:** 6

**Main Tables Used:**

- Customers
- Orders
- Order Items
- Products
- Sellers
- Payments

**Main SQL Concepts:**

- CREATE VIEW
- DROP VIEW
- CTEs
- INNER JOIN
- GROUP BY
- COUNT
- SUM
- AVG
- ROUND
- TO_TIMESTAMP
- TO_CHAR

**Difficulty Level:**

Advanced

---

## 10. Conclusion

Phase 07 transformed complex SQL queries into reusable database objects by creating analytical Views.

These Views simplify reporting, improve SQL maintainability, and provide a standardized data layer that can be directly integrated with Business Intelligence tools such as Power BI.

This phase represents an important step toward building scalable and maintainable analytical systems.

---

## 11. Next Phase

The next phase focuses on the Final SQL Report.

All analyses developed throughout the project will be consolidated into a comprehensive business report containing executive KPIs, strategic insights, and recommendations for decision-makers.