# SQL Sales Performance Analysis

**Personal Data Analyst Portfolio Project · Northwind Sales Analysis · 2016–May 2018**

## 1. Introduction

I created this project to practise SQL and show how I can use data to answer business questions.

I worked with the Northwind sample database to explore sales, products, customers, orders and shipping activity.

The main goal was to understand what was selling well, which customers generated the most sales and how orders were handled.

## 2. Project objectives

The main goals of this project were:

- Calculate total sales and the average order value.
- Find the products and categories with the highest sales.
- Identify the customers who generated the most sales.
- Explore how orders and sales changed over time.
- Compare order shipping times across shipping companies.
- Find high-value orders and products with low sales.

## 3. Data exploration & preparation

I started by exploring the database and checking the tables and the information they contained.

- Explored the 13 tables used in the project.
- Looked at sample rows to understand the data.
- Checked how the tables were connected.
- Used joins to bring together information about customers, orders, products and shipping companies.

## 4. SQL analysis

I used SQL queries to answer the business questions.

The analysis included:

- Total sales, total orders and average order value.
- Sales and quantities by product.
- Sales by product category.
- Sales and order counts by customer.
- Orders and sales by year and month.
- Average time from order date to shipping date.
- High-value customers and orders, and products with low sales.

## 5. Key findings

Here are some of the main results:

| **Indicator**               | **Result**   |
| --------------------------- | ------------ |
| Total sales                 | 1,265,793.04 |
| Total orders                | 830          |
| Average order value         | 1,525.05     |
| Customers in the database   | 93           |
| Average time until shipping | 8.49 days    |

**Other findings:**

- Côte de Blaye had the highest sales by product.
- Beverages was the top category by sales.
- QUICK-Stop was the top customer by sales.
- Federal Shipping had the shortest average time until shipping.

### Explore the results

![Sales Dashboard Preview](image.png)

[**Explore the Interactive Sales Dashboard →**](https://martabelmonteandres-bit.github.io/sql-sales-performance-analysis/)

Discover more findings and business insights in the [Insights & Conclusions](insights_and_conclusions.md)

## 6. Conclusions

The analysis helped me understand which products, categories and customers generated the most sales.

It also showed differences in shipping times between the shipping companies.

These results can help a business review its sales and shipping activity and decide where to look more closely.

## 7. Tools & technologies

- **SQL:** to explore, filter, join and analyse the data.
- **DuckDB:** to store and query the database.
- **DBeaver Community Edition:** to connect to the database and write SQL queries.
- **GitHub:** to store and share the project.
- **GitHub Pages:** to publish the dashboard online.

## 8. Project structure

The repository is organised into the following folders and files:

```text
SQL_Sales_Performance_Analysis/
│
├── README.md
├── insights_and_conclusions.md
├── index.html
├── images/
│   └── dashboard.png
├── data/
│   ├── northwind.duckdb
│   └── northwind.sqlite
└── sql/
    ├── 01_database_exploration.sql
    ├── 02_sales_overview.sql
    ├── 03_product_analysis.sql
    ├── 04_customer_analysis.sql
    ├── 05_order_analysis.sql
    ├── 06_shipping_analysis.sql
    └── 07_business_insights.sql
```

## 9. Dataset & limitations

**Dataset:** Northwind sample database.

A few important things to keep in mind:

- The database contains sample business data from 2016 to May 2018.
- The data does not cover a full year for every year.
- Shipping time is measured from the order date to the shipping date. It does not show when the order arrived at the customer.
- The high-value and low-sales filters use limits chosen for this analysis. They are not official business rules.
- The results describe this sample database and may not represent a real company's current performance.

## 10. Use of AI

I used AI tools throughout this project to support my learning, improve my code, explore different approaches and solve technical issues.

It was a useful tool during the development of the project, helping me work more efficiently and build my data analysis skills.
