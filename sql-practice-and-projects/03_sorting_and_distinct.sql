DROP TABLE IF EXISTS employees;

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    name VARCHAR(50),
    department VARCHAR(40),
    salary INT,
    hire_year INT
);

INSERT INTO employees (emp_id, name, department, salary, hire_year) VALUES
(1, 'Riya', 'Engineering', 75000, 2021),
(2, 'Daniel', 'Marketing', 52000, 2022),
(3, 'Karan', 'Engineering', 82000, 2020),
(4, 'Hannah', 'HR', 48000, 2023),
(5, 'Vikram', 'Marketing', 58000, 2021),
(6, 'Chloe', 'Engineering', 69000, 2023);

-- get unique department names
SELECT DISTINCT department FROM employees;

-- sort by salary from lowest to highest
SELECT name, department, salary FROM employees
ORDER BY salary ASC;

-- sort by salary from highest to lowest
SELECT name, department, salary FROM employees
ORDER BY salary DESC;

-- sort by department alphabetically, then by highest salary first
SELECT name, department, salary FROM employees
ORDER BY department ASC, salary DESC;

-- find the top 3 highest paid employees
SELECT name, salary FROM employees
ORDER BY salary DESC
LIMIT 3;
