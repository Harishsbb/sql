DROP TABLE IF EXISTS sales;

CREATE TABLE sales (
    sale_id INT PRIMARY KEY,
    product VARCHAR(50),
    category VARCHAR(40),
    quantity INT,
    price DECIMAL(10, 2)
);

INSERT INTO sales (sale_id, product, category, quantity, price) VALUES
(1, 'Keyboard', 'Accessories', 3, 40.00),
(2, 'Monitor', 'Displays', 2, 220.00),
(3, 'USB Cable', 'Accessories', 5, 10.00),
(4, 'Webcam', 'Accessories', 1, 65.00),
(5, 'Laptop Stand', 'Accessories', 2, 35.00),
(6, '27-inch Monitor', 'Displays', 1, 310.00);

-- count total number of sales rows
SELECT COUNT(*) AS total_sales FROM sales;

-- total items sold across all rows
SELECT SUM(quantity) AS total_items_sold FROM sales;

-- total revenue
SELECT SUM(quantity * price) AS total_revenue FROM sales;

-- average product price
SELECT AVG(price) AS average_price FROM sales;

-- cheapest and most expensive item
SELECT
    MIN(price) AS lowest_price,
    MAX(price) AS highest_price
FROM sales;
