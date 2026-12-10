-- 03 | Aggregate functions and clauses
-- Topics: COUNT, SUM, AVG, MIN, MAX, aliases, NULL handling, WHERE, ORDER BY,
--         GROUP BY, HAVING, LIMIT, OFFSET, DISTINCT, BETWEEN, IN, LIKE,
--         UNION, UNION ALL, UPDATE, DELETE

CREATE DATABASE IF NOT EXISTS mysql_practice;
USE mysql_practice;

DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS customers;

CREATE TABLE employees (
    emp_id     INT PRIMARY KEY AUTO_INCREMENT,
    emp_name   VARCHAR(30),
    department VARCHAR(20),
    city       VARCHAR(20),
    salary     DECIMAL(10,2),
    commission DECIMAL(10,2),          -- NULL means no commission
    hire_date  DATE
);

INSERT INTO employees (emp_name, department, city, salary, commission, hire_date)
VALUES
    ('Anuj',   'IT',      'Pune',   60000, 5000, '2022-02-28'),
    ('Rohan',  'IT',      'Mumbai', 75000, NULL, '2020-06-15'),
    ('Meera',  'HR',      'Pune',   42000, 3000, '2019-09-01'),
    ('Prasad', 'Sales',   'Nashik', 38000, 6000, '2021-03-10'),
    ('Abhi',   'Sales',   'Pune',   45000, NULL, '2018-11-20'),
    ('Riya',  'Finance', 'Mumbai', 52000, 4000, '2017-04-18'),
    ('Varun',  'Sales',   'Pune',   48000, 8000, '2021-07-05'),
    ('Divya',  'IT',      'Nashik', 90000, NULL, '2019-01-12'),
    ('Nikhil', 'HR',      'Mumbai', 40000, 2000, '2022-01-17'),
    ('Isha',   'Finance', 'Pune',   85000, NULL, '2020-10-09');

SELECT * FROM employees;

-- ---------------------------------------------------------------
-- Aggregate functions (an alias is created with AS)
-- ---------------------------------------------------------------
SELECT COUNT(*) AS total_emp FROM employees;                      -- counts all rows
SELECT COUNT(commission) AS total_comm_count FROM employees;      -- counts non-NULL values
SELECT SUM(salary) AS total_salary FROM employees;
SELECT AVG(salary) AS avg_salary FROM employees;
SELECT MIN(salary) AS min_salary, MAX(salary) AS max_salary FROM employees;
SELECT MIN(hire_date) AS first_hire, MAX(hire_date) AS last_hire FROM employees;

-- Several aggregates in one query (no comma before FROM)
SELECT COUNT(*)        AS total_emp,
       SUM(salary)     AS total_salary,
       AVG(salary)     AS avg_salary,
       MIN(hire_date)  AS min_hire_date
FROM employees;

-- NULL values: COUNT(*) counts rows, the others ignore NULL
SELECT COUNT(*)          AS total_emp,
       COUNT(commission) AS commission_count,
       SUM(commission)   AS total_commission,
       AVG(commission)   AS avg_commission
FROM employees;

-- ---------------------------------------------------------------
-- WHERE: filters individual rows
-- ---------------------------------------------------------------
SELECT * FROM employees WHERE department = 'IT';
SELECT * FROM employees WHERE salary > 70000;
SELECT * FROM employees WHERE department <> 'IT';

-- ---------------------------------------------------------------
-- ORDER BY, LIMIT, OFFSET
-- ---------------------------------------------------------------
SELECT emp_name, salary FROM employees ORDER BY salary ASC;
SELECT emp_name, salary FROM employees ORDER BY salary DESC;
SELECT * FROM employees ORDER BY department ASC, salary DESC;

SELECT * FROM employees ORDER BY emp_id LIMIT 5;
SELECT * FROM employees ORDER BY emp_id LIMIT 5 OFFSET 4;   -- rows 5 to 9

-- ---------------------------------------------------------------
-- GROUP BY and HAVING
-- ---------------------------------------------------------------
SELECT department, COUNT(*) AS total_emp
FROM employees
GROUP BY department;

SELECT department, AVG(salary) AS avg_salary
FROM employees
GROUP BY department;

-- HAVING filters the groups after GROUP BY
SELECT department, COUNT(*) AS total_emp
FROM employees
GROUP BY department
HAVING COUNT(*) > 2;

-- WHERE filters rows first, HAVING filters the groups
SELECT department, AVG(salary) AS avg_salary
FROM employees
WHERE city = 'Pune'
GROUP BY department
HAVING AVG(salary) > 50000
ORDER BY avg_salary DESC
LIMIT 5;

-- ---------------------------------------------------------------
-- DISTINCT, BETWEEN, IN, LIKE
-- ---------------------------------------------------------------
SELECT DISTINCT department FROM employees;
SELECT DISTINCT city FROM employees;

SELECT * FROM employees WHERE salary BETWEEN 50000 AND 70000;   -- both ends included
SELECT * FROM employees WHERE department IN ('IT', 'HR');
SELECT * FROM employees WHERE salary IN (38000, 42000, 45000);

SELECT * FROM employees WHERE emp_name LIKE 'A%';    -- starts with A
SELECT * FROM employees WHERE emp_name LIKE '%a';    -- ends with a
SELECT * FROM employees WHERE emp_name LIKE '%an%';  -- contains an
SELECT * FROM employees WHERE emp_name LIKE '_a%';   -- second letter is a

-- ---------------------------------------------------------------
-- UNION removes duplicates, UNION ALL keeps them
-- ---------------------------------------------------------------
CREATE TABLE customers (
    customer_id   INT PRIMARY KEY,
    customer_name VARCHAR(30),
    city          VARCHAR(20)
);

INSERT INTO customers VALUES (1, 'Yash', 'Pune'), (2, 'Tanvi', 'Delhi'), (3, 'Kunal', 'Nashik');

SELECT city FROM employees
UNION
SELECT city FROM customers;

SELECT city FROM employees
UNION ALL
SELECT city FROM customers;

-- ---------------------------------------------------------------
-- UPDATE and DELETE: always use WHERE
-- ---------------------------------------------------------------
UPDATE employees SET emp_name = 'Anuj Kakad' WHERE emp_id = 1;
SELECT * FROM employees WHERE emp_id = 1;

DELETE FROM employees WHERE emp_id = 10;
SELECT COUNT(*) AS remaining FROM employees;
