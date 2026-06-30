# Part 4: SQL Business Analysis

## Student Details

- Student Name: aparnamookhey 
- Student ID: rotman_ddm_2602035 
- Repository name: aparnamookhey_rotman_ddm_2602035_part4_sql_business_analysis`



## Assignment Title

SQL Relational Database and Analytical Queries for an E-Commerce Business

## Project Summary

This project uses SQLite to create a small database for an online business. The database stores customers, products, orders, order items, and payments. After creating the tables and inserting sample data, I wrote SQL queries to answer reporting and business questions.

## Database Used

SQLite

## Repository Structure

```text
studentname_studentid_part4_sql_business_analysis/
|-- README.md
|-- schema/
|   |-- create_tables.sql
|   +-- erd.png
|-- data/
|   +-- insert_data.sql
|-- queries/
|   |-- 01_basic_select.sql
|   |-- 02_filtering_and_case.sql
|   |-- 03_aggregations.sql
|   |-- 04_joins.sql
|   |-- 05_subqueries.sql
|   +-- 06_business_insights.sql
+-- outputs/
    +-- screenshots/
```

## Tables

- `customers` stores customer name, email, city, region, segment, and signup date
- `products` stores product name, category, selling price, and cost price
- `orders` stores each order with customer, order date, status, and delivery city
- `order_items` stores the products inside each order with quantity and selling price
- `payments` stores payment method, status, amount, and payment date for each order

## Relationships

- One customer can place many orders
- One order can have many order items
- One product can be used in many order items
- Each order has one payment record in this sample dataset
- `orders.customer_id` links to `customers.customer_id`
- `order_items.order_id` links to `orders.order_id`
- `order_items.product_id` links to `products.product_id`
- `payments.order_id` links to `orders.order_id`

## ERD

![ERD](schema/erd.png)

## Schema Notes

- Each table has a primary key
- Foreign keys connect related tables
- Important fields use NOT NULL
- Customer email is unique
- CHECK rules are used for segment, order status, payment status, quantity, and price fields

## Data Summary

- Customers: 22
- Products: 22
- Orders: 50
- Order items: 100
- Payments: 50

The sample data includes different cities, regions, customer segments, product categories, order statuses, and payment statuses. It also includes customers with no orders, orders with multiple products, and one product that was never ordered.

## How to Run

Open the terminal in this folder and start SQLite:

```bash
sqlite3 ecommerce_analysis.db
```

Then run the files in this order:

```sql
.read schema/create_tables.sql
.read data/insert_data.sql
.read queries/01_basic_select.sql
.read queries/02_filtering_and_case.sql
.read queries/03_aggregations.sql
.read queries/04_joins.sql
.read queries/05_subqueries.sql
.read queries/06_business_insights.sql
```

For clearer output in the terminal, these commands can also be used before running the query files:

```sql
.headers on
.mode column
```

## Query Files

- `01_basic_select.sql` has simple `SELECT` queries, sorting, distinct values, aliases, and calculated columns
- `02_filtering_and_case.sql` has filters by region, price, date, email, status, and `CASE` logic
- `03_aggregations.sql` has totals, averages, grouped revenue, grouped profit, top products, and `HAVING`
- `04_joins.sql` combines customers, orders, products, order items, and payments
- `05_subqueries.sql` uses subqueries for above-average checks, customers with no orders, and customers buying from multiple categories
- `06_business_insights.sql` contains business-focused queries with comments

## Screenshots

### Tables created successfully

![Tables Created](outputs/screenshots/01_tables_created_successfully.png)

### Sample inserted data

![Sample Data](outputs/screenshots/02_sample_inserted_data.png)

### Aggregation query output

![Aggregation Output](outputs/screenshots/03_aggregation_queries_output.png)

### Join query output

![Join Output](outputs/screenshots/04_join_queries_output.png)

### Subquery and business insight output

![Subquery And Insight Output](outputs/screenshots/05_subquery_business_insight_output.png)

## Business Insights

1. Consumer segment gives the highest successful payment revenue at 7546.00, so this segment is important for retention and offers.
2. West region gives the highest successful payment revenue at 6171.00, showing strong sales in that region.
3. Electronics gives the highest gross profit at 4216.00, so it should get more focus in stock and promotion planning.
4. Cash on Delivery has the highest failed payment rate at 40.00 percent, so this method needs review.
5. Ananya Roy has spent 1649.00 successfully but has not ordered after 2025-04-26, so she is a good customer for a win back offer.
6. Wireless Mouse, Notebook Set, and Desk Lamp sell often but do not bring high profit, so their pricing or bundling can be improved.
7. Travel Adapter was never ordered, so it may need better visibility or may not match customer demand.
8. Small Business segment has the highest average order value at 766.17, which makes it useful for premium bundles.
9. Tablet Mini, Office Chair, and Air Fryer give good profit even with lower quantity sold, so promoting them could improve profit.

## Assumptions

- SQLite is used for creating tables, loading data, and running queries
- One payment record is stored for each order
- Revenue queries mainly use successful payments
- Refunded payments are kept in the data but not counted as successful revenue
- Inactive high value customer means the latest order date is before 2025-05-01
- Terms like frequently sold, low profit, high profit, and low quantity follow the thresholds written in the SQL comments

## Final Check

- Required folder structure is present
- `schema/create_tables.sql`, `schema/erd.png`, and `data/insert_data.sql` are included
- All 6 query files are included
- SQL files were tested in SQLite
- Screenshot evidence is saved in `outputs/screenshots`
- README includes run steps, screenshots, insights, and assumptions
