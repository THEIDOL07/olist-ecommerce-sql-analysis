CREATE DATABASE olist;

USE olist;

CREATE TABLE customers (
    customer_id CHAR(32) PRIMARY KEY,
    customer_unique_id CHAR(32),
    zip_code_prefix CHAR(5),
    city VARCHAR(100),
    state CHAR(2)
);

CREATE TABLE orders (
    order_id CHAR(32) PRIMARY KEY,
    customer_id CHAR(32),
    order_status VARCHAR(20),
    purchased_at DATETIME,
    approved_at DATETIME,
    shipped_at DATETIME,
    delivered_at DATETIME,
    estimated_delivery DATETIME,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE products (
    product_id CHAR(32) PRIMARY KEY,
    category_name VARCHAR(100)
);

CREATE TABLE order_items (
    order_id CHAR(32),
    order_item_id INT,
    product_id CHAR(32),
    seller_id CHAR(32),
    shipping_limit DATETIME,
    price DECIMAL(10,2),
    freight_value DECIMAL(10,2),
    PRIMARY KEY (order_id, order_item_id),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE TABLE payments (
    order_id CHAR(32),
    payment_sequential INT,
    payment_type VARCHAR(20),
    installments INT,
    payment_value DECIMAL(10,2),
    PRIMARY KEY (order_id, payment_sequential),
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

CREATE TABLE category_translation (
    category_name VARCHAR(100) PRIMARY KEY,
    category_english VARCHAR(100)
);

CREATE TABLE reviews (
    review_id CHAR(32),
    order_id CHAR(32),
    review_score TINYINT,
    PRIMARY KEY (review_id, order_id),
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);