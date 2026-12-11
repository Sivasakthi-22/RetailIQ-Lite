# RetailIQ Lite
A pure MySQL 8+ retail sales and inventory analytics project. All data is fictional.

## Run in VS Code
Connect to your local MySQL server as root for setup. Open setup.sql and execute the entire script. Then run analytics.sql one query at a time. Run transaction_demo.sql together in one connection. No DELIMITER, routines or triggers. The setup uses INSERT IGNORE to avoid duplicate seed IDs on reruns; it does not reset changed data.

## Design
Customers 1:N Orders; Orders 1:N Order Items; Products 1:N Order Items; Categories 1:N Products. Order items have a composite primary key and store historical price and cost. Stock is a current snapshot, not automatically calculated from historical orders. Gross profit excludes operating expenses and taxes.

## Expected fresh setup
6 customers, 3 categories, 8 products, 8 orders, 12 order items. Revenue 8440, gross profit 3180 (see analytics query for actual results). Customer Ravi has no orders. Transaction demo temporarily changes keyboard stock from 15 to 20 then restores it to 15.

## Concepts
Keys, constraints, joins, aggregates, HAVING, subqueries, CTE, window functions, views, primary-key indexes, EXPLAIN, transactions and rollback.

## Limitations
No automatic stock deduction, payment processing or GUI. This is an analytics database, not a production order-processing system. Capture actual query screenshots after running locally.
