USE retailiq_lite;
-- Execute together in the same connection. Demonstrates a reversible restock.
START TRANSACTION;
SELECT stock FROM products WHERE id=1;
UPDATE products SET stock=stock+5 WHERE id=1;
SELECT stock FROM products WHERE id=1;
ROLLBACK;
SELECT stock FROM products WHERE id=1;
