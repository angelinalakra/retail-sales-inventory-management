# Retail Sales & Inventory Management System

A MySQL portfolio project for a fictional Indian electronics retailer. It demonstrates relational database design, SQL querying, reporting, stored procedures, triggers and test planning.

## Technology
- MySQL 8.0+
- MySQL Workbench

## Run the project
Open MySQL Workbench, connect to your local MySQL server, then execute these scripts in order:
1. `sql/01_schema.sql`
2. `sql/02_seed_data.sql`
3. `sql/03_business_queries.sql`
4. `sql/04_views_procedures_triggers.sql`
5. `sql/05_demo.sql`

**Important:** `01_schema.sql` drops and recreates the `retail_management` database. Do not run it against a database containing data you need.

## Database entities
Customers place orders. Orders contain order items. Each order item references a product. Suppliers provide products. Orders may have payment records.

## Features demonstrated
- Primary keys, foreign keys, UNIQUE, NOT NULL and CHECK constraints
- INNER JOIN and LEFT JOIN
- GROUP BY, HAVING and aggregate functions
- Subqueries, CTEs and window functions
- Views, stored procedures and triggers
- Test cases and business reporting queries

All records are fictional and are provided for learning and demonstration.
