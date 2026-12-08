DROP TABLE IF EXISTS staff;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE staff (
    staff_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    age INT CHECK (age >= 18),
    role VARCHAR(30) DEFAULT 'Intern',
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

INSERT INTO departments (dept_id, dept_name) VALUES
(1, 'Engineering'),
(2, 'Design');

-- valid inserts
INSERT INTO staff (staff_id, name, email, age, role, dept_id) VALUES
(1, 'Ishaan', 'ishaan@example.com', 24, 'Developer', 1),
(2, 'Zara', 'zara@example.com', 22, 'UI Designer', 2);

-- omitting role uses the DEFAULT value ('Intern')
INSERT INTO staff (staff_id, name, email, age, dept_id) VALUES
(3, 'Leo', 'leo@example.com', 19, 1);

SELECT * FROM staff;

-- examples that violate constraints (uncomment to test):
-- INSERT INTO staff (staff_id, name, email, age, dept_id) VALUES (4, NULL, 'a@example.com', 20, 1);        -- NOT NULL fails
-- INSERT INTO staff (staff_id, name, email, age, dept_id) VALUES (5, 'Raj', 'ishaan@example.com', 25, 1); -- UNIQUE email fails
-- INSERT INTO staff (staff_id, name, email, age, dept_id) VALUES (6, 'Mia', 'mia@example.com', 16, 1);    -- CHECK (age >= 18) fails
-- INSERT INTO staff (staff_id, name, email, age, dept_id) VALUES (7, 'Sam', 'sam@example.com', 21, 99);   -- FOREIGN KEY fails
