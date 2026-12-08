DROP TABLE IF EXISTS products;

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(60),
    category VARCHAR(40),
    price DECIMAL(10, 2),
    stock INT
);

INSERT INTO products (product_id, product_name, category, price, stock) VALUES
(1, 'Laptop Pro', 'Electronics', 950.00, 12),
(2, 'Wireless Mouse', 'Electronics', 25.50, 45),
(3, 'Office Chair', 'Furniture', 180.00, 8),
(4, 'Desk Lamp', 'Furniture', 35.00, NULL),
(5, 'Smartphone X', 'Electronics', 650.00, 15),
(6, 'Notebook Set', 'Stationery', 12.00, 100),
(7, 'Standing Desk', 'Furniture', 320.00, 5);

-- filter by exact category
SELECT * FROM products
WHERE category = 'Electronics';

-- combine conditions with AND / OR
SELECT product_name, price FROM products
WHERE category = 'Electronics' AND price < 700;

SELECT product_name, category FROM products
WHERE category = 'Furniture' OR category = 'Stationery';

-- exclude a category using NOT
SELECT product_name, category FROM products
WHERE NOT category = 'Stationery';

-- range check with BETWEEN
SELECT product_name, price FROM products
WHERE price BETWEEN 30 AND 350;

-- match multiple values with IN
SELECT product_name, category FROM products
WHERE category IN ('Electronics', 'Stationery');

-- pattern matching with LIKE
SELECT product_name FROM products
WHERE product_name LIKE '%Desk%';

SELECT product_name FROM products
WHERE product_name LIKE 'Laptop%';

-- check for missing values using IS NULL / IS NOT NULL
SELECT product_name, stock FROM products
WHERE stock IS NULL;

SELECT product_name, stock FROM products
WHERE stock IS NOT NULL;
