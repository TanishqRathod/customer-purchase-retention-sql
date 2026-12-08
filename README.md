# Customer Purchase Behavior and Retention Analysis

## Project Overview

This project analyzes customer purchase behavior using SQL and generates a customer-level report based on completed orders and revenue.

The analysis helps identify high-value customers, understand purchase frequency, and compare customer revenue within different cities.

## Database

- MySQL 8.0+
- Tables: `customers`, `orders`

## SQL Concepts Used

- Database and table creation
- Primary and foreign keys
- LEFT JOIN
- Aggregate functions: COUNT, SUM, AVG
- CASE statements
- Common Table Expressions (CTEs)
- DISTINCT
- DATE_FORMAT
- COALESCE
- DENSE_RANK() window function

## Business Requirements

The report calculates:

1. Customer ID and name
2. Customer city
3. Total completed orders
4. Total completed revenue
5. Number of distinct months with completed orders
6. Average completed order value
7. Customer segmentation:
   - High Value
   - Medium Value
   - Low Value
   - No Purchase
8. Revenue ranking within each city

## Important Considerations

- Cancelled orders are excluded from completed-order calculations.
- Customers without completed orders are included in the report.
- Revenue ranking is calculated separately for each city.
- Customers with equal revenue receive the same rank using DENSE_RANK().

## How to Run

1. Create the database and tables by executing `schema.sql`.
2. Insert sample records by executing `sample_data.sql`.
3. Run `customer_analysis.sql` to generate the final report.

## Project Purpose

This project demonstrates practical SQL skills for customer analytics, purchase behavior analysis, revenue reporting, and customer segmentation.
