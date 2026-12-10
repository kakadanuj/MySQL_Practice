-- 06 | ALTER, views, indexes and CASE
-- Topics: RENAME TABLE, ALTER TABLE (ADD, MODIFY, RENAME COLUMN, DROP COLUMN),
--         DATE format, CREATE VIEW, CREATE INDEX, CASE
-- Needs MySQL 8.0 for RENAME COLUMN.

CREATE DATABASE IF NOT EXISTS mysql_practice;
USE mysql_practice;

DROP VIEW  IF EXISTS high_sal_emp;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS streamline;
DROP TABLE IF EXISTS team;

-- ---------------------------------------------------------------
-- RENAME TABLE and ALTER TABLE
-- ---------------------------------------------------------------
CREATE TABLE team (
    team_id      INT PRIMARY KEY,
    manager_name VARCHAR(20),
    team_name    VARCHAR(20)
);

INSERT INTO team VALUES (1, 'Anuj', 'Dev'), (2, 'Rohan', 'Test');

RENAME TABLE team TO streamline;               -- use the new name from now on

ALTER TABLE streamline ADD city VARCHAR(20);   -- existing rows get NULL
ALTER TABLE streamline MODIFY manager_name CHAR(30);
ALTER TABLE streamline RENAME COLUMN manager_name TO manager;

DESCRIBE streamline;
SELECT * FROM streamline;

ALTER TABLE streamline DROP COLUMN city;
DESCRIBE streamline;

-- ---------------------------------------------------------------
-- DATE values use the format YYYY-MM-DD
-- ---------------------------------------------------------------
CREATE TABLE employees (
    emp_id     INT PRIMARY KEY,
    name       VARCHAR(20),
    department VARCHAR(20),
    salary     DECIMAL(10,2),
    hire_date  DATE
);

INSERT INTO employees VALUES
    (1, 'Anuj',   'IT',      90000, '2026-08-23'),
    (2, 'Rohan',  'IT',      75000, '2025-06-15'),
    (3, 'Meera',  'HR',      42000, '2024-09-01'),
    (4, 'Prasad', 'Sales',   38000, '2025-03-10'),
    (5, 'Abhi',   'Sales',   45000, '2024-11-20'),
    (6, 'Riya',  'Finance', 52000, '2023-04-18');

-- Error 1292: Incorrect date value (wrong format)
-- INSERT INTO employees VALUES (7, 'Varun', 'IT', 48000, '01-11-2026');

-- ---------------------------------------------------------------
-- VIEW: a saved SELECT query (it stores the query, not a copy of the data)
-- ---------------------------------------------------------------
CREATE VIEW high_sal_emp AS
SELECT emp_id, name, salary, department
FROM employees
WHERE salary > 50000;

SELECT * FROM high_sal_emp;

DROP VIEW high_sal_emp;

-- ---------------------------------------------------------------
-- INDEX: helps MySQL find rows faster; adds some work to INSERT/UPDATE/DELETE
-- ---------------------------------------------------------------
CREATE INDEX fast_access_salary ON employees(salary);

SHOW INDEX FROM employees;

SELECT * FROM employees WHERE salary = 38000;   -- query the table, not the index

DROP INDEX fast_access_salary ON employees;

-- ---------------------------------------------------------------
-- CASE: conditions are checked from top to bottom, the first match wins
-- ---------------------------------------------------------------
SELECT name, salary,
    CASE
        WHEN salary < 30000  THEN 'Low'
        WHEN salary <= 70000 THEN 'Medium'
        ELSE 'High'
    END AS salary_category
FROM employees;

-- ---------------------------------------------------------------
-- Destructive commands (be careful; they cannot be rolled back)
-- ---------------------------------------------------------------
-- TRUNCATE TABLE employees;
-- DROP TABLE employees;
-- DROP DATABASE mysql_practice;
