# Task 3: SQL for Data Analysis

## Project Title
**E-commerce Sales Analysis Using SQL**

## 1. Project Overview

This project focuses on analyzing e-commerce data using SQL queries in MySQL Workbench. The objective is to retrieve, filter, manipulate, and analyze structured data to identify useful business insights.

A sample e-commerce database was created containing customer, product, order, and order item information.

## 2. Objectives

- Retrieve data using SELECT statements.
- Filter records using WHERE conditions.
- Sort data using ORDER BY.
- Analyze data using GROUP BY.
- Perform INNER JOIN, LEFT JOIN, and RIGHT JOIN operations.
- Write subqueries for advanced analysis.
- Use aggregate functions such as SUM, AVG, COUNT, MIN, and MAX.
- Create views for business analysis.
- Optimize queries using indexes and EXPLAIN.

## 3. Tools and Technologies

- **Database:** MySQL
- **SQL Editor:** MySQL Workbench
- **Language:** Structured Query Language (SQL)

## 4. Database Structure

The project contains four tables:

| Table Name | Description |
|---|---|
| customers | Stores customer information |
| products | Stores product details and prices |
| orders | Stores customer order information |
| order_items | Stores products and quantities associated with orders |

## 5. SQL Concepts Implemented

### Basic Queries
- SELECT
- WHERE
- DISTINCT
- ORDER BY

### Aggregate Functions
- COUNT()
- SUM()
- AVG()
- MIN()
- MAX()

### Data Analysis
- GROUP BY
- INNER JOIN
- LEFT JOIN
- RIGHT JOIN

### Advanced SQL
- Subqueries
- CREATE VIEW
- CREATE INDEX
- EXPLAIN

## 6. Business Analysis Performed

The following business questions were analyzed:

1. Retrieve all customer and product records.
2. Identify products costing more than ₹1,000.
3. Find the highest-priced products.
4. Calculate the total number of customers.
5. Calculate the average product price.
6. Identify category-wise product counts.
7. Calculate revenue by product category.
8. Retrieve customer order details using JOIN operations.
9. Identify customers without orders.
10. Find products priced above the average price.
11. Identify top customers based on spending.
12. Analyze sales using SQL views.

## 7. Key Insights

- Calculated total revenue from completed orders.
- Identified product categories based on revenue.
- Analyzed customer purchasing activity.
- Identified products priced above the average.
- Examined order distribution by status.

**Total completed-order revenue: ₹185,900** (based on the sample dataset).

## 8. Project Screenshots

Screenshots of database creation, table creation, SQL queries, joins, subqueries, aggregate analysis, views, and indexes are available in the `screenshots` folder.

## 9. Project Folder Structure

```text
Task-3-SQL-Data-Analysis/
│
├── task3_ecommerce_analysis_complete.sql
├── README.md
│
└── screenshots/
    ├── 01_workbench_connection.webp
    ├── 02_database_created.webp
    ├── 03_tables_created.webp
    ├── 04_sample_data_inserted.webp
    ├── 05_basic_sql_queries.webp
    ├── 06_aggregate_analysis.webp
    ├── 07_join_operations.webp
    ├── 08_subqueries.webp
    └── 09_views_and_indexes.webp
```

## 10. Conclusion

This project provided practical experience in using SQL for data analysis. It demonstrates how to retrieve, filter, combine, and analyze structured data using different SQL operations.

The project helped develop practical knowledge of database management, relational data analysis, aggregate functions, joins, subqueries, views, and query optimization.

## 11. Author

**Boorla Pranith**

B.Tech – Computer Science and Information Technology

**GitHub:** [pranithboorla256](https://github.com/pranithboorla256-creator/Task-3-SQL-Data-Analysis)
