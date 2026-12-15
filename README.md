# Task 3: SQL for Data Analysis

## Project Title
**E-Commerce Sales Analysis Using SQL**

## 1. Project Overview

This project focuses on analyzing e-commerce data using SQL queries in MySQL Workbench.

The project uses the **Brazilian E-Commerce Public Dataset by Olist**, which contains real-world e-commerce records related to customers, orders, products, sellers, payments, and customer reviews.

The objective is to retrieve, filter, manipulate, and analyze structured data using SQL and identify meaningful business insights.

## 2. Dataset Information

- **Dataset Name:** Brazilian E-Commerce Public Dataset by Olist
- **Source:** [Kaggle – Olist Brazilian E-Commerce Dataset](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)
- **Format:** CSV
- **Database:** MySQL
- **SQL Tool:** MySQL Workbench

### Dataset Files

The dataset folder contains the following CSV files:

1. `olist_customers_dataset.csv`
2. `olist_orders_dataset.csv`
3. `olist_order_items_dataset.csv`
4. `olist_products_dataset.csv`
5. `olist_order_payments_dataset.csv`
6. `olist_order_reviews_dataset.csv`
7. `olist_sellers_dataset.csv`
8. `olist_geolocation_dataset.csv`
9. `product_category_name_translation.csv`

## 3. Objectives

- Import e-commerce CSV files into MySQL.
- Retrieve data using SELECT statements.
- Filter records using WHERE conditions.
- Sort data using ORDER BY.
- Analyze data using GROUP BY and HAVING.
- Perform INNER JOIN, LEFT JOIN, and RIGHT JOIN operations.
- Write subqueries for advanced analysis.
- Use aggregate functions such as SUM, AVG, COUNT, MIN, and MAX.
- Create views for business analysis.
- Optimize queries using indexes and EXPLAIN.

## 4. Database Structure

The project uses relational data from the following datasets:

| Table | Description |
|---|---|
| customers | Customer information |
| orders | Customer order information |
| order_items | Products and quantities in orders |
| products | Product details and categories |
| order_payments | Payment information |
| order_reviews | Customer reviews and ratings |
| sellers | Seller information |
| geolocation | Geographic location information |
| category_translation | Product category translations |

## 5. SQL Concepts

### Basic Queries
- SELECT
- WHERE
- DISTINCT
- ORDER BY
- LIMIT

### Aggregate Functions
- COUNT()
- SUM()
- AVG()
- MIN()
- MAX()

### Data Analysis
- GROUP BY
- HAVING
- INNER JOIN
- LEFT JOIN
- RIGHT JOIN

### Advanced SQL
- Subqueries
- CREATE VIEW
- CREATE INDEX
- EXPLAIN

## 6. Business Analysis Areas

The project is designed to investigate the following business questions:

1. How many customers are registered?
2. What is the distribution of orders by status?
3. Which product categories have the highest sales?
4. What is the total order revenue?
5. Which payment methods are most commonly used?
6. Which products generate the highest sales?
7. Which sellers have the highest order activity?
8. What are the customer review score distributions?
9. How do orders change over time?
10. Which customers have placed multiple orders?

## 7. Project Insights

The analysis will identify useful business information, including:

- Customer purchasing patterns.
- Order status distribution.
- Product category performance.
- Revenue and payment trends.
- Seller performance.
- Customer satisfaction through reviews.
- Order trends over time.

*Final numerical findings will be added after executing the SQL analysis on the Olist dataset.*

## 8. Project Screenshots

Screenshots of the following activities will be included:

- MySQL Workbench connection.
- Database and table creation.
- Dataset import.
- Basic SQL queries.
- Aggregate analysis.
- JOIN operations.
- Subqueries.
- Views and indexes.

## 9. Project Folder Structure

```text
Task-3-SQL-Data-Analysis/
│
├── README.md
├── task3_ecommerce_analysis_complete.sql
│
├── dataset/
│   ├── olist_customers_dataset.csv
│   ├── olist_orders_dataset.csv
│   ├── olist_order_items_dataset.csv
│   ├── olist_products_dataset.csv
│   ├── olist_order_payments_dataset.csv
│   ├── olist_order_reviews_dataset.csv
│   ├── olist_sellers_dataset.csv
│   ├── olist_geolocation_dataset.csv
│   └── product_category_name_translation.csv
│
└── screenshots/
```

## 10. Tools and Technologies

- MySQL
- MySQL Workbench
- Structured Query Language (SQL)
- CSV Dataset
- Visual Studio Code
- Git and GitHub

## 11. Learning Outcomes

- Understand relational database structures.
- Import and work with a real-world e-commerce dataset.
- Write SQL queries for data retrieval and analysis.
- Understand relationships between customers, orders, products, and sellers.
- Apply joins, subqueries, and aggregate functions.
- Generate useful business insights from structured data.

## 12. Conclusion

This project demonstrates the practical application of SQL for e-commerce data analysis. It provides experience in importing structured data, querying relational tables, performing analytical operations, and extracting business insights using MySQL.

## 13. Author

**Boorla Pranith**

B.Tech – Computer Science and Information Technology

**GitHub:** [pranithboorla256-creator](https://github.com/pranithboorla256-creator)

---

**Dataset Credit:** Brazilian E-Commerce Public Dataset by Olist, available on Kaggle.
