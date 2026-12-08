DROP TABLE IF EXISTS students;

CREATE TABLE students (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    grade VARCHAR(5),
    city VARCHAR(50)
);

-- insert sample student records
INSERT INTO students (id, name, age, grade, city) VALUES
(1, 'Aarav', 20, 'B', 'Pune'),
(2, 'Maya', 21, 'B', 'Mumbai'),
(3, 'Liam', 19, 'A', 'Delhi'),
(4, 'Sofia', 22, 'C', 'Bangalore'),
(5, 'Noah', 20, 'D', 'Chennai');

-- view all rows
SELECT * FROM students;

-- select only specific columns
SELECT name, grade FROM students;

-- update Maya's grade
UPDATE students
SET grade = 'A'
WHERE id = 2;

-- remove a student record
DELETE FROM students
WHERE id = 5;

-- check the final table
SELECT * FROM students;
