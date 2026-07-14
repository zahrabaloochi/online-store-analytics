# Phase 05 – Common Table Expressions (CTEs)

---

## 1. Objective

The objective of this phase was to simplify complex SQL queries using Common Table Expressions (CTEs) while performing advanced business analysis. CTEs were used to improve query readability, enhance maintainability, and create reusable intermediate result sets for analytical reporting.

---

## 2. Business Scenario

As business questions become more sophisticated, SQL queries often become longer and more difficult to understand.

Instead of writing deeply nested subqueries, Common Table Expressions (CTEs) provide a cleaner and more organized approach for breaking complex analytical problems into logical steps.

This phase focuses on applying CTEs to customer segmentation, revenue analysis, seller evaluation, product performance, and customer lifetime value calculations.

---

## 3. Dataset Overview

The following datasets were used during this phase:

- Customers
- Orders
- Order Items
- Products
- Sellers
- Payments

These datasets were combined using CTEs to build reusable analytical models and answer complex business questions.

---

## 4. Tasks Performed

The following analytical tasks were completed:

### Customer Analysis

- Identified VIP customers based on total spending.
- Segmented customers into spending groups.
- Calculated Customer Lifetime Value (CLV).
- Identified repeat customers.

### Sales Analysis

- Ranked monthly revenue performance.
- Compared revenue across different time periods.

### Product Analysis

- Identified the best-selling product category within each state.
- Evaluated product performance using sales volume, revenue, and average price.

### Seller Analysis

- Identified the highest-performing seller in each state.
- Classified sellers based on revenue performance.

---

## 5. SQL Techniques Used

The following SQL concepts were applied:

- Common Table Expressions (CTEs)
- INNER JOIN
- GROUP BY
- HAVING
- CASE
- Aggregate Functions
- COUNT()
- SUM()
- AVG()
- ROUND()
- ORDER BY
- LIMIT
- TO_TIMESTAMP()
- TO_CHAR()

---

## 6. Key Findings

The CTE-based analysis revealed several important findings:

- A relatively small number of customers contribute a significant portion of total revenue.
- Customers can be effectively segmented according to their purchasing behavior.
- Customer Lifetime Value provides a reliable measure of long-term customer contribution.
- Product performance differs considerably across states and categories.
- Seller performance varies significantly in terms of generated revenue.
- Monthly revenue rankings reveal clear differences in business performance over time.

---

## 7. Business Insights

This phase demonstrates how CTEs can transform complex analytical logic into structured and readable SQL queries.

Instead of relying on deeply nested subqueries, CTEs improve query organization while supporting advanced business analyses such as customer segmentation, lifetime value measurement, seller evaluation, and product performance assessment.

These analyses provide valuable information for marketing strategies, customer retention, sales optimization, and operational planning.

---

## 8. Challenges

Several technical challenges were encountered during this phase:

- Designing reusable intermediate datasets using CTEs.
- Organizing complex analytical logic into multiple query stages.
- Combining multiple datasets while maintaining accurate aggregations.
- Creating meaningful customer and seller classifications.
- Improving SQL readability without sacrificing performance.

These challenges were successfully addressed through modular SQL design using Common Table Expressions.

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

- Common Table Expressions (CTEs)
- INNER JOIN
- GROUP BY
- HAVING
- CASE
- COUNT
- SUM
- AVG
- ROUND
- ORDER BY
- LIMIT
- TO_TIMESTAMP
- TO_CHAR

**Difficulty Level:**

Advanced

---

## 10. Conclusion

Phase 05 demonstrated the effectiveness of Common Table Expressions in solving complex business problems.

By separating analytical logic into reusable components, SQL queries became significantly easier to read, maintain, and extend. The resulting analyses provide deeper business insights while establishing a scalable approach for future analytical development.

---

## 11. Next Phase

The next phase introduces SQL Window Functions.

Window Functions will be used to perform advanced ranking, cumulative calculations, moving averages, and analytical comparisons without reducing the level of detail in the dataset.