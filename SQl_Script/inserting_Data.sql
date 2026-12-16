USE olist;

SET GLOBAL local_infile = 1;

LOAD DATA LOCAL INFILE 'D:/projects/SQL/Database/olist_customers_dataset.csv'
INTO TABLE customers
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

SELECT COUNT(*) FROM customers;

LOAD DATA LOCAL INFILE 'D:/projects/SQL/Database/olist_orders_dataset.csv'
INTO TABLE orders
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(order_id, customer_id, order_status, @p, @a, @s, @d, @e)
SET purchased_at = NULLIF(@p, ''),
    approved_at = NULLIF(@a, ''),
    shipped_at = NULLIF(@s, ''),
    delivered_at = NULLIF(@d, ''),
    estimated_delivery = NULLIF(TRIM(TRAILING '\r' FROM @e), '');
    
SELECT COUNT(*) FROM orders;

LOAD DATA LOCAL INFILE 'D:/projects/SQL/Database/olist_products_dataset.csv'
INTO TABLE products
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(product_id, @cat, @x, @x, @x, @x, @x, @x, @x)
SET category_name = NULLIF(@cat, '');

LOAD DATA LOCAL INFILE 'D:/projects/SQL/Database/olist_order_items_dataset.csv'
INTO TABLE order_items
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(order_id, order_item_id, product_id, seller_id, shipping_limit, price, @f)
SET freight_value = TRIM(TRAILING '\r' FROM @f);

LOAD DATA LOCAL INFILE 'D:/projects/SQL/Database/olist_order_payments_dataset.csv'
INTO TABLE payments
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(order_id, payment_sequential, payment_type, installments, @v)
SET payment_value = TRIM(TRAILING '\r' FROM @v);

LOAD DATA LOCAL INFILE 'D:/projects/SQL/Database/product_category_name_translation.csv'
INTO TABLE category_translation
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(category_name, @en)
SET category_english = TRIM(TRAILING '\r' FROM @en);

SELECT 'products' AS tbl, COUNT(*) AS total_rows FROM products
UNION ALL SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL SELECT 'payments', COUNT(*) FROM payments
UNION ALL SELECT 'translation', COUNT(*) FROM category_translation;

LOAD DATA LOCAL INFILE 'D:/projects/SQL/Database/olist_order_reviews_dataset.csv'
INTO TABLE reviews
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' ENCLOSED BY '"' ESCAPED BY ''
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(review_id, order_id, review_score, @title, @message, @created, @answered);


SELECT COUNT(*) FROM reviews;

SHOW WARNINGS;