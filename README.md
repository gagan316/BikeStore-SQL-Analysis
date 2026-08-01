# BikeStore-SQL-Analysis
SQL-based analysis of the BikeStore database using joins, CTEs, window functions, views, and business-driven queries.

# 🚲 BikeStore SQL Analysis Project

A SQL-based business analysis project using the BikeStore Sample Database to explore sales performance, customer behavior, inventory, and product trends through data analysis and advanced SQL techniques.

---

## Project Overview

This project analyzes the BikeStore Sample Database using SQL to solve real-world business problems and extract meaningful insights from sales, customers, products, brands, and inventory data.

The project demonstrates both fundamental and advanced SQL concepts, including joins, aggregate functions, subqueries, Common Table Expressions (CTEs), window functions, views, and data quality checks.

---

## Objectives

* Perform data quality checks before analysis.
* Analyze customer purchasing behavior.
* Evaluate product and brand performance.
* Measure sales across categories, cities, and time.
* Apply advanced SQL concepts to solve business questions.
* Generate meaningful business insights from relational data.

---

## Database Overview

The BikeStore database consists of the following tables:

* Customers
* Orders
* Order_Items
* Products
* Categories
* Brands
* Stores
* Stocks
* Staffs

### Entity Relationship Diagram

The original BikeStore dataset includes an Entity Relationship (ER) Diagram that illustrates the relationships between the database tables. Please refer to the official dataset page for the ER Diagram.

---

## SQL Concepts Used

* Data Quality Checks

  * Duplicate Detection
  * NULL Value Detection

* Joins

  * INNER JOIN
  * LEFT JOIN
  * RIGHT JOIN

* Aggregate Functions

  * SUM()
  * COUNT()
  * AVG()

* GROUP BY

* ORDER BY

* LIMIT

* CASE Statements

* Subqueries

* EXISTS / NOT EXISTS

* Views

* Common Table Expressions (CTEs)

* Window Functions

  * ROW_NUMBER()
  * DENSE_RANK()
  * LAG()

---

## Business Questions Answered

* Identified customers who purchased Electric Bikes.
* Calculated total sales by category.
* Identified the top revenue-generating categories.
* Found the top customers based on total sales.
* Determined the cities generating the highest sales.
* Identified the most stocked products.
* Found the most ordered bikes.
* Identified the top-performing staff members.
* Compared brand performance based on quantity sold and revenue.
* Identified products with discounts greater than 10%.
* Determined the most affordable and premium brands based on average selling price.
* Identified products that have been ordered and those that have never been ordered.
* Ranked the highest-priced products within each category.
* Compared monthly sales using the LAG() window function.
* Identified the second most ordered bike using subqueries and window functions.
* Categorized bikes into Budget, Affordable, Premium, and Luxury segments using CASE statements.
* Identified the highest revenue customer in each city.
* Determined the top-selling product for each brand.

---

## Key Insights

* Performed data validation by checking duplicate records and missing values.
* Analyzed sales performance across different product categories.
* Evaluated customer purchasing behavior using revenue-based analysis.
* Compared city-wise sales performance.
* Identified inventory trends by analyzing stocked products.
* Evaluated brand performance using sales quantity and revenue.
* Compared monthly sales trends using SQL window functions.
* Ranked products and customers using analytical functions.
* Applied business logic to categorize products by pricing.
* Demonstrated advanced SQL techniques for solving analytical business problems.

---

## Technologies Used

* MySQL
* SQL
* MySQL Workbench

---

## Project Structure

```text
BikeStore-SQL-Analysis/
│
├── BikeStore_SQL_Project.sql
└── README.md
```

---

## Dataset

This project uses the BikeStore Sample Database available on Kaggle.

Dataset Source:

https://www.kaggle.com/datasets/dillonmyrick/bike-store-sample-database

---

## Credits

This project uses the BikeStore Sample Database created by the original dataset authors.

Dataset Source:
https://www.kaggle.com/datasets/dillonmyrick/bike-store-sample-database


The dataset and ER Diagram are the intellectual property of their respective creators and are referenced solely for educational and portfolio purposes. They are not redistributed or used for commercial purposes.

---

## Skills Demonstrated

* SQL Query Writing
* Data Cleaning
* Data Analysis
* Relational Database Management
* Business Intelligence
* Window Functions
* Common Table Expressions (CTEs)
* Views
* Subqueries
* Data Aggregation
* Analytical Thinking

---

## Author

**Gagan Moolya**

Linked in: linkedin.com/in/gaganmoolya

Aspiring Data Analyst | Python • SQL • Excel • Power BI

