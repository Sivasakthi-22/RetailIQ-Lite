-- Run once on MySQL 8+. Uses a separate database.
CREATE DATABASE IF NOT EXISTS retailiq_lite;
USE retailiq_lite;
CREATE TABLE IF NOT EXISTS customers(id INT PRIMARY KEY, name VARCHAR(80) NOT NULL, city VARCHAR(60) NOT NULL);
CREATE TABLE IF NOT EXISTS categories(id INT PRIMARY KEY, name VARCHAR(60) UNIQUE NOT NULL);
CREATE TABLE IF NOT EXISTS products(id INT PRIMARY KEY, category_id INT NOT NULL, name VARCHAR(80) NOT NULL, price DECIMAL(10,2) NOT NULL CHECK(price>0), cost DECIMAL(10,2) NOT NULL CHECK(cost>=0), stock INT NOT NULL CHECK(stock>=0), FOREIGN KEY(category_id) REFERENCES categories(id));
CREATE TABLE IF NOT EXISTS orders(id INT PRIMARY KEY, customer_id INT NOT NULL, order_date DATE NOT NULL, FOREIGN KEY(customer_id) REFERENCES customers(id));
CREATE TABLE IF NOT EXISTS order_items(order_id INT, product_id INT, quantity INT NOT NULL CHECK(quantity>0), unit_price DECIMAL(10,2) NOT NULL, unit_cost DECIMAL(10,2) NOT NULL, PRIMARY KEY(order_id,product_id), FOREIGN KEY(order_id) REFERENCES orders(id), FOREIGN KEY(product_id) REFERENCES products(id));
INSERT IGNORE INTO customers VALUES (1,'Arun','Chennai'),(2,'Priya','Madurai'),(3,'Kavin','Chennai'),(4,'Meera','Coimbatore'),(5,'Divya','Salem'),(6,'Ravi','Chennai');
INSERT IGNORE INTO categories VALUES (1,'Electronics'),(2,'Stationery'),(3,'Household');
INSERT IGNORE INTO products VALUES (1,1,'Keyboard',1200,800,15),(2,1,'Mouse',600,350,4),(3,2,'Notebook',80,45,40),(4,2,'Pen',20,10,100),(5,3,'Bottle',300,180,3),(6,3,'Lunch box',450,280,20),(7,1,'Headphones',1500,1000,8),(8,2,'Folder',100,60,0);
INSERT IGNORE INTO orders VALUES (1,1,'2026-01-05'),(2,2,'2026-01-15'),(3,1,'2026-02-02'),(4,3,'2026-02-12'),(5,4,'2026-03-01'),(6,2,'2026-03-10'),(7,5,'2026-03-15'),(8,3,'2026-03-20');
INSERT IGNORE INTO order_items VALUES (1,1,1,1200,800),(1,2,2,600,350),(2,3,5,80,45),(2,4,10,20,10),(3,5,2,300,180),(4,7,1,1500,1000),(4,2,1,600,350),(5,6,2,450,280),(6,1,1,1200,800),(6,3,3,80,45),(7,5,1,300,180),(8,4,5,20,10);
CREATE OR REPLACE VIEW sales_summary AS SELECT o.id AS order_id,o.customer_id,o.order_date,SUM(i.quantity*i.unit_price) AS revenue,SUM(i.quantity*(i.unit_price-i.unit_cost)) AS gross_profit FROM orders o JOIN order_items i ON o.id=i.order_id GROUP BY o.id,o.customer_id,o.order_date;
SHOW TABLES;
