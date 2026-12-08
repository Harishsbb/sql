DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(40)
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    name VARCHAR(50),
    dept_id INT,
    salary INT
);

INSERT INTO departments (dept_id, dept_name) VALUES
(1, 'Engineering'),
(2, 'Marketing'),
(3, 'Finance'),
(4, 'Support');

INSERT INTO employees (emp_id, name, dept_id, salary) VALUES
(1, 'Kabir', 1, 80000),
(2, 'Meera', 1, 90000),
(3, 'Lucas', 2, 55000),
(4, 'Nina', 3, 62000),
(5, 'Omar', 2, 48000);

-- employees earning more than the company average salary
SELECT name, salary
FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees);

-- employees who work in Engineering or Finance using IN
SELECT name, dept_id
FROM employees
WHERE dept_id IN (
    SELECT dept_id
    FROM departments
    WHERE dept_name IN ('Engineering', 'Finance')
);

-- departments that currently have no employees
SELECT dept_name
FROM departments
WHERE dept_id NOT IN (SELECT dept_id FROM employees);

-- subquery in FROM: find departments with an average salary above 60000
SELECT dept_id, avg_salary
FROM (
    SELECT dept_id, AVG(salary) AS avg_salary
    FROM employees
    GROUP BY dept_id
) AS dept_averages
WHERE avg_salary > 60000;
