# Final Project Report – Online Store Analytics

---

## 1. Executive Summary

This project presents a comprehensive end-to-end SQL analysis of the Olist Brazilian E-commerce dataset using PostgreSQL.

The primary objective was to transform raw transactional data into meaningful business insights by applying professional SQL techniques. Throughout the project, the database was explored, validated, integrated, analyzed, and prepared for Business Intelligence reporting.

The final outcome includes reusable SQL scripts, analytical reports, database views, and a structured data layer that can be directly integrated with visualization tools such as Power BI.

---

## 2. Project Objectives

The project was designed to achieve the following objectives:

- Explore the database structure.
- Assess overall data quality.
- Integrate multiple relational tables.
- Answer business questions using SQL.
- Calculate key business KPIs.
- Apply advanced SQL techniques.
- Build reusable database views.
- Prepare clean analytical datasets.
- Create a scalable foundation for Business Intelligence reporting.

---

## 3. Project Workflow

The project was completed through eight structured phases:

| Phase | Description |
|-------|-------------|
| Phase 01 | Database Exploration |
| Phase 02 | Data Quality Assessment |
| Phase 03 | SQL JOIN Operations |
| Phase 04 | Business Analysis |
| Phase 05 | Common Table Expressions (CTEs) |
| Phase 06 | Window Functions |
| Phase 07 | SQL Views |
| Phase 08 | Data Preparation |

Each phase builds upon the previous one, following a professional data analytics workflow.

---

## 4. Dataset Overview

The project uses the publicly available Olist Brazilian E-commerce dataset.

Main datasets include:

- Customers
- Orders
- Order Items
- Products
- Sellers
- Payments
- Reviews
- Geolocation
- Product Category Translation

Together, these datasets describe the complete lifecycle of customer purchases, payment processing, product sales, seller activity, and customer feedback.

---

## 5. SQL Skills Demonstrated

This project demonstrates a wide range of SQL skills, including:

### Database Exploration

- SELECT
- WHERE
- ORDER BY
- LIMIT
- DISTINCT

### Data Quality

- NULL detection
- Duplicate checking
- Aggregate validation

### Data Integration

- INNER JOIN
- Multi-table JOINs

### Business Analysis

- Aggregate Functions
- GROUP BY
- HAVING
- CASE
- KPI calculations

### Advanced SQL

- Common Table Expressions (CTEs)
- Window Functions
- ROW_NUMBER()
- RANK()
- DENSE_RANK()
- LAG()

### Database Objects

- CREATE VIEW
- CREATE SCHEMA

### Data Transformation

- TO_TIMESTAMP()
- TO_CHAR()
- ROUND()
- UPPER()
- INITCAP()

---

## 6. Key Business Findings

Several important business insights were identified during the analysis:

### Customer Insights

- Customer activity is concentrated in a limited number of Brazilian states.
- A relatively small group of customers generates a significant portion of total revenue.
- Repeat customers contribute substantially to long-term business value.

### Sales Insights

- Monthly revenue demonstrates clear seasonal fluctuations.
- Average order value remains relatively stable across the analyzed period.
- Most orders are successfully delivered.

### Product Insights

- Product sales are concentrated within a limited number of categories.
- Certain categories consistently generate the highest revenue.
- Product popularity varies significantly between categories.

### Seller Insights

- Revenue generation is concentrated among a relatively small number of sellers.
- Seller performance differs considerably across regions.
- High-performing sellers contribute disproportionately to marketplace revenue.

### Payment Insights

- Credit Card is the dominant payment method.
- Alternative payment methods account for a much smaller share of transactions.

---

## 7. Business Recommendations

Based on the analytical results, several strategic recommendations can be made:

- Increase customer retention initiatives for high-value customers.
- Develop loyalty programs targeting repeat buyers.
- Expand inventory within top-performing product categories.
- Support lower-performing sellers through operational improvements.
- Continue optimizing the Credit Card payment experience.
- Monitor seasonal sales trends to improve inventory planning.
- Use customer geographic information for regional marketing campaigns.

---

## 8. Dashboard Overview

The SQL outputs generated throughout this project were designed to support Business Intelligence dashboards.

Typical dashboard components include:

- Executive KPIs
- Revenue Trends
- Monthly Sales
- Customer Distribution
- Product Performance
- Seller Rankings
- Payment Analysis
- Customer Satisfaction Metrics

These dashboards provide decision-makers with a comprehensive overview of business performance.

---

## 9. Technologies Used

The project was developed using the following technologies:

| Technology | Purpose |
|------------|---------|
| PostgreSQL | Database Management |
| SQL | Data Analysis |
| DBeaver | SQL Development |
| Python | Data Cleaning & EDA |
| Power BI | Dashboard Development |
| Git & GitHub | Version Control |
| VS Code | Project Documentation |

---

## 10. Project Outcomes

By completing this project, the following deliverables were produced:

- Structured SQL scripts
- Business analytical reports
- Executive KPIs
- Advanced SQL queries
- Reusable database Views
- Data preparation layer
- Power BI dashboard
- Project documentation
- GitHub portfolio project

---

## 11. Challenges

Several technical challenges were encountered throughout the project:

- Understanding a normalized relational database.
- Managing complex JOIN operations.
- Working with timestamp conversions.
- Designing reusable SQL components.
- Applying Window Functions correctly.
- Organizing business logic into maintainable SQL scripts.

Each challenge was addressed through incremental development and best SQL practices.

---

## 12. Future Improvements

Potential future enhancements include:

- Creating Stored Procedures.
- Implementing Materialized Views.
- Automating ETL pipelines.
- Adding SQL indexes for performance optimization.
- Building interactive dashboards with advanced filtering.
- Integrating Python automation for scheduled reporting.

---

## 13. Conclusion

This project demonstrates a complete SQL analytics workflow, starting from raw transactional data and ending with business-ready analytical datasets and executive reporting.

Throughout the project, professional SQL techniques—including JOINs, Aggregate Functions, Common Table Expressions (CTEs), Window Functions, Views, and Data Preparation—were applied to solve real-world business problems.

The resulting solution provides a scalable analytical framework suitable for Business Intelligence, dashboard development, and data-driven decision-making.

This project also serves as a practical portfolio demonstrating proficiency in SQL, PostgreSQL, data analysis, and business analytics.