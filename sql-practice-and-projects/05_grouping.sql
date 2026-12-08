DROP TABLE IF EXISTS orders;

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(40),
    amount DECIMAL(10, 2),
    status VARCHAR(20)
);

INSERT INTO orders (order_id, customer_name, city, amount, status) VALUES
(101, 'Ananya', 'Mumbai', 250.00, 'Completed'),
(102, 'Ben', 'Delhi', 120.00, 'Completed'),
(103, 'Ananya', 'Mumbai', 180.00, 'Completed'),
(104, 'Clara', 'Pune', 90.00, 'Cancelled'),
(105, 'Dev', 'Delhi', 310.00, 'Completed'),
(106, 'Elena', 'Pune', 150.00, 'Completed'),
(107, 'Ben', 'Delhi', 75.00, 'Pending');

-- number of orders and total spending per city
SELECT
    city,
    COUNT(*) AS order_count,
    SUM(amount) AS total_spent
FROM orders
GROUP BY city;

-- average order amount by status
SELECT
    status,
    COUNT(*) AS total_orders,
    AVG(amount) AS avg_amount
FROM orders
GROUP BY status;

-- filter rows before grouping using WHERE
SELECT
    city,
    SUM(amount) AS completed_sales
FROM orders
WHERE status = 'Completed'
GROUP BY city;

-- filter grouped results using HAVING (cities with more than 1 order)
SELECT
    city,
    COUNT(*) AS order_count,
    SUM(amount) AS total_spent
FROM orders
GROUP BY city
HAVING COUNT(*) > 1
ORDER BY total_spent DESC;
