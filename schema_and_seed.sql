CREATE DATABASE ecommerce_db;
USE ecommerce_db;

CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(150) UNIQUE,
    phone VARCHAR(20),
    city VARCHAR(100)
);

CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(150),
    category VARCHAR(100),
    price DECIMAL(10,2),
    stock_quantity INT
);

CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    order_item_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    subtotal DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE TABLE payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    payment_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    payment_method VARCHAR(50),
    amount DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

INSERT INTO customers (first_name, last_name, email, phone, city)
VALUES 
('Alice', 'Njoroge', 'alice@example.com', '0712345678', 'Nairobi'),
('Brian', 'Otieno', 'brian@example.com', '0722334455', 'Kisumu'),
('Cynthia', 'Wambui', 'cynthia@example.com', '0733445566', 'Mombasa');

INSERT INTO products (product_name, category, price, stock_quantity)
VALUES
('Smartphone', 'Electronics', 25000.00, 15),
('Laptop', 'Electronics', 85000.00, 10),
('Shoes', 'Fashion', 4000.00, 30),
('Watch', 'Accessories', 6000.00, 25);

-- Order for Alice
INSERT INTO orders (customer_id, total_amount)
VALUES (1, 31000.00);

INSERT INTO order_items (order_id, product_id, quantity, subtotal)
VALUES 
(1, 1, 1, 25000.00),
(1, 4, 1, 6000.00);

INSERT INTO payments (order_id, payment_method, amount)
VALUES (1, 'Mpesa', 31000.00);


CREATE VIEW customer_order_summary AS
SELECT c.first_name, c.last_name, COUNT(o.order_id) AS total_orders, 
       SUM(o.total_amount) AS total_spent
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id;

DELIMITER //
CREATE TRIGGER update_stock_after_order
AFTER INSERT ON order_items
FOR EACH ROW
BEGIN
    UPDATE products 
    SET stock_quantity = stock_quantity - NEW.quantity
    WHERE product_id = NEW.product_id;
END;
//
DELIMITER ;


DELIMITER //
CREATE PROCEDURE get_customer_orders(IN cust_id INT)
BEGIN
    SELECT o.order_id, o.order_date, p.product_name, oi.quantity, oi.subtotal
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    JOIN products p ON p.product_id = oi.product_id
    WHERE o.customer_id = cust_id;
END;
//
DELIMITER ;
