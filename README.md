# Amazon US Sales Analysis Project

## Overview
I have worked on analysing a dataset of over 20,000 sales records from an e-commerce platform. This project involves extensive querying of customer behaviour, product performance and sales trends using PotsgreSQL. 

Through this project, I have tackled various SQL problems, including revenue analysis, customer segmentation, and inventory management.

The project also focuses on data cleaning, handling null values, and solving real-world business problems using structured queries.

An ERD diagram is included to visually represent the database schema and relationships between tables. 

## Database Setup & Design
### Schema Structure
- The database contains 9 tables : category, customers, inventory, order_items, order, payments, products, seller, and shipping.
- THese tables are designed with Primary Keys, Foreign Key Constraints, and proper indexing to maintain data integrity and optimise query performance.
- You can find the SQL script for setting up the database [here](https://github.com/ajpatel89/Amazon_Sales_Analysis/blob/main/scripts/1.%20create_tables.sql).

### Constraints
- Referential integrity is enforced using foreign keys.
- Default values and data types are applied where necessary to maintain consistency.
- Uniqueness is guaranteed for fields like: product_id, order_id, and customer_id.

## Task: Data Cleaning
I cleaned the dataset by:
  - Removing duplicates - duplicates in the customer and order tables were identified and removed.
  - Handling missing values - null values in critical fields (e.g: customer_address, payment_status) were either filled with default values or handled using appropriate methods.


