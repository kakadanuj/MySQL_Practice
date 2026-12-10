-- 04 | Joins
-- Topics: INNER, LEFT, RIGHT, FULL OUTER (with UNION), CROSS, SELF, multiple joins
-- Sample data is arranged so that one employee has no department (Abhi)
-- and one department has no employees (Finance).

CREATE DATABASE IF NOT EXISTS mysql_practice;
USE mysql_practice;

DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS locations;

CREATE TABLE locations (
    location_id INT PRIMARY KEY,
    city        VARCHAR(20)
);

CREATE TABLE departments (
    department_id   INT PRIMARY KEY,
    department_name VARCHAR(20),
    location_id     INT
);

CREATE TABLE employees (
    emp_id        INT PRIMARY KEY,
    emp_name      VARCHAR(20),
    department_id INT,
    manager_id    INT,
    salary        DECIMAL(10,2)
);

INSERT INTO locations VALUES (1, 'Pune'), (2, 'Mumbai');

INSERT INTO departments VALUES
    (1, 'IT',      1),
    (2, 'HR',      1),
    (3, 'Sales',   2),
    (4, 'Finance', 2);

INSERT INTO employees VALUES
    (1, 'Anuj',   1,    NULL, 60000),
    (2, 'Rohan',  1,    1,    75000),
    (3, 'Meera',  2,    1,    42000),
    (4, 'Prasad', 3,    2,    38000),
    (5, 'Abhi',   NULL, 2,    45000);

-- ---------------------------------------------------------------
-- INNER JOIN: only rows that match in both tables
-- ---------------------------------------------------------------
SELECT e.emp_name, d.department_name
FROM employees AS e
INNER JOIN departments AS d
    ON e.department_id = d.department_id;

-- ---------------------------------------------------------------
-- LEFT JOIN: every employee, NULL when there is no department
-- ---------------------------------------------------------------
SELECT e.emp_name, d.department_name
FROM employees AS e
LEFT JOIN departments AS d
    ON e.department_id = d.department_id;

-- ---------------------------------------------------------------
-- RIGHT JOIN: every department, NULL when there is no employee
-- ---------------------------------------------------------------
SELECT e.emp_name, d.department_name
FROM employees AS e
RIGHT JOIN departments AS d
    ON e.department_id = d.department_id;

-- ---------------------------------------------------------------
-- FULL OUTER JOIN is not supported in MySQL: LEFT JOIN + UNION + RIGHT JOIN
-- ---------------------------------------------------------------
SELECT e.emp_name, d.department_name
FROM employees AS e
LEFT JOIN departments AS d
    ON e.department_id = d.department_id

UNION

SELECT e.emp_name, d.department_name
FROM employees AS e
RIGHT JOIN departments AS d
    ON e.department_id = d.department_id;

-- ---------------------------------------------------------------
-- CROSS JOIN: every combination (5 employees x 4 departments = 20 rows)
-- ---------------------------------------------------------------
SELECT e.emp_name, d.department_name
FROM employees AS e
CROSS JOIN departments AS d;

-- ---------------------------------------------------------------
-- SELF JOIN: the employees table joined with itself to show the manager
-- ---------------------------------------------------------------
SELECT e.emp_name AS employee,
       m.emp_name AS manager
FROM employees AS e
LEFT JOIN employees AS m
    ON e.manager_id = m.emp_id;

-- ---------------------------------------------------------------
-- WHERE and GROUP BY with a join
-- ---------------------------------------------------------------
SELECT e.emp_name, d.department_name
FROM employees AS e
INNER JOIN departments AS d
    ON e.department_id = d.department_id
WHERE d.department_name = 'IT';

SELECT d.department_name, COUNT(e.emp_id) AS total_employees
FROM departments AS d
LEFT JOIN employees AS e
    ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name;

-- ---------------------------------------------------------------
-- Multiple joins in one query
-- ---------------------------------------------------------------
SELECT e.emp_name, d.department_name, l.city
FROM employees AS e
INNER JOIN departments AS d
    ON e.department_id = d.department_id
INNER JOIN locations AS l
    ON d.location_id = l.location_id;
