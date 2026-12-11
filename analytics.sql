USE retailiq_lite;
-- 1. All products
SELECT * FROM products;
-- 2. Low stock
SELECT name,stock FROM products WHERE stock<=5 ORDER BY stock;
-- 3. Products with category
SELECT p.name,c.name AS category FROM products p JOIN categories c ON p.category_id=c.id;
-- 4. Total revenue and gross profit
SELECT SUM(revenue) AS revenue,SUM(gross_profit) AS gross_profit FROM sales_summary;
-- 5. Monthly sales
SELECT DATE_FORMAT(order_date,'%Y-%m') AS month,SUM(revenue) AS revenue FROM sales_summary GROUP BY month ORDER BY month;
-- 6. Customer spending including non-buyers
SELECT c.name,COALESCE(SUM(s.revenue),0) AS spending FROM customers c LEFT JOIN sales_summary s ON c.id=s.customer_id GROUP BY c.id,c.name ORDER BY spending DESC;
-- 7. Best selling products
SELECT p.name,SUM(i.quantity) AS units FROM products p JOIN order_items i ON p.id=i.product_id GROUP BY p.id,p.name ORDER BY units DESC;
-- 8. Above average price
SELECT name,price FROM products WHERE price>(SELECT AVG(price) FROM products);
-- 9. Repeat customers
SELECT customer_id,COUNT(*) AS purchases FROM orders GROUP BY customer_id HAVING COUNT(*)>1;
-- 10. Customers without orders
SELECT name FROM customers c WHERE NOT EXISTS(SELECT 1 FROM orders o WHERE o.customer_id=c.id);
-- 11. Category revenue
SELECT c.name,SUM(i.quantity*i.unit_price) AS revenue FROM categories c JOIN products p ON c.id=p.category_id JOIN order_items i ON p.id=i.product_id GROUP BY c.id,c.name;
-- 12. Ranking using CTE and window function
WITH spending AS (SELECT customer_id,SUM(revenue) AS total FROM sales_summary GROUP BY customer_id) SELECT customer_id,total,DENSE_RANK() OVER(ORDER BY total DESC) AS sales_rank FROM spending;
-- 13. Running revenue
SELECT order_id,order_date,revenue,SUM(revenue) OVER(ORDER BY order_date,order_id ROWS UNBOUNDED PRECEDING) AS running_revenue FROM sales_summary;
-- 14. Inventory cost value
SELECT SUM(stock*cost) AS inventory_value FROM products;
-- 15. Inspect query plan (primary key index)
EXPLAIN SELECT * FROM products WHERE id=1;
-- 16. Order details
SELECT o.id,c.name AS customer,p.name AS product,i.quantity,i.unit_price FROM orders o JOIN customers c ON o.customer_id=c.id JOIN order_items i ON o.id=i.order_id JOIN products p ON p.id=i.product_id;
