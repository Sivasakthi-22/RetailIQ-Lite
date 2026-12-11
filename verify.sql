USE retailiq_lite;

SELECT COUNT(*) AS total_customers FROM customers;

SELECT COUNT(*) AS total_products FROM products;

SELECT COUNT(*) AS total_orders FROM orders;

SELECT COUNT(*) AS total_items FROM order_items;

SELECT * FROM retailiq_lite.products;