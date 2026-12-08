DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(40)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total DECIMAL(10, 2)
);

INSERT INTO customers (customer_id, name, city) VALUES
(1, 'Arjun', 'Mumbai'),
(2, 'Neha', 'Delhi'),
(3, 'Sam', 'Pune'),
(4, 'Tara', 'Jaipur');

INSERT INTO orders (order_id, customer_id, order_date, total) VALUES
(1001, 1, '2025-01-10', 140.00),
(1002, 2, '2025-01-12', 85.50),
(1003, 1, '2025-01-15', 210.00),
(1004, 5, '2025-01-18', 60.00);

-- INNER JOIN: only matching customers and orders
SELECT c.name, c.city, o.order_id, o.total
FROM customers c
INNER JOIN orders o ON c.customer_id = o.customer_id;

-- LEFT JOIN: all customers, even if they have no orders
SELECT c.name, o.order_id, o.total
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id;

-- find customers who have never placed an order
SELECT c.customer_id, c.name
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

-- RIGHT JOIN: all orders, including orders without a matching customer
SELECT c.name, o.order_id, o.total
FROM customers c
RIGHT JOIN orders o ON c.customer_id = o.customer_id;
