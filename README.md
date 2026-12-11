\# E-Commerce Order \& Revenue Analytics (SQL)



A relational SQL database and analytics project designed to track customers, product inventory, order statuses, and revenue performance.



\## Database Schema

\- \*\*customers\*\*: Stores customer profile details and registration dates.

\- \*\*products\*\*: Stores product catalog, pricing (`CHECK` constraints), and stock levels.

\- \*\*orders\*\*: Tracks customer orders and fulfillment status (`Delivered`, `Shipped`, `Cancelled`).

\- \*\*order\_items\*\*: Resolves the many-to-many relationship between orders and products.



\## SQL Concepts Demonstrated

\- \*\*DDL \& Constraints\*\*: `PRIMARY KEY`, `FOREIGN KEY`, `UNIQUE`, `NOT NULL`, `DEFAULT`, and `CHECK`.

\- \*\*Joins\*\*: `INNER JOIN` across 4 tables and `LEFT JOIN` to identify inactive customers.

\- \*\*Aggregations\*\*: `GROUP BY`, `HAVING`, `SUM()`, `COUNT(DISTINCT ...)`, and `AVG()`.

\- \*\*Advanced SQL\*\*: Common Table Expressions (`WITH`), Window Functions (`RANK() OVER`), `CASE` statements, and scalar subqueries.



\## How to Run

1\. Execute `schema.sql` to create all tables and constraints.

2\. Execute `sample\_data.sql` to populate sample records.

3\. Execute `analysis\_queries.sql` to run the 8 business intelligence queries.

