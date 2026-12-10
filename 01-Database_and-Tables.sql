-- 01 | Database and tables
-- Topics: SHOW, CREATE DATABASE, USE, data types, CREATE TABLE, DESCRIBE,
--         INSERT, SELECT, CHAR vs VARCHAR, DECIMAL
-- Tested on MySQL 8.0. Run top to bottom; it recreates the tables it needs.

SHOW DATABASES;

CREATE DATABASE IF NOT EXISTS mysql_practice;   -- IF NOT EXISTS avoids Error 1007
USE mysql_practice;

SHOW TABLES;

-- ---------------------------------------------------------------
-- Data types: INT, VARCHAR(n), CHAR(n), DECIMAL(p,s)
-- ---------------------------------------------------------------
DROP TABLE IF EXISTS interns;

CREATE TABLE interns (
    srno     INT,
    name     VARCHAR(20),
    domain   VARCHAR(20),
    duration INT
);

DESCRIBE interns;

INSERT INTO interns (srno, name, domain, duration)
VALUES (1, 'Anuj', 'Python', 6);

INSERT INTO interns (srno, name, domain, duration)
VALUES (2, 'Rohan', 'DA', 8);

SELECT * FROM interns;
SELECT srno, name FROM interns;
SELECT srno, name, domain FROM interns;

-- ---------------------------------------------------------------
-- CHAR(5) allows at most 5 characters; DECIMAL(10,2) stores exact values
-- ---------------------------------------------------------------
DROP TABLE IF EXISTS employee;

CREATE TABLE employee (
    emp_id   INT,
    emp_name VARCHAR(15),
    role     CHAR(5),
    salary   DECIMAL(10,2)
);

DESCRIBE employee;

INSERT INTO employee (emp_id, emp_name, role, salary)
VALUES (101, 'Anuj', 'SRDEV', 50000);

-- Error 1406: Data too long for column 'role' (6 characters in a CHAR(5) column)
-- INSERT INTO employee (emp_id, emp_name, role, salary)
-- VALUES (102, 'Rohan', 'SRDEV1', 60000);

INSERT INTO employee (emp_id, emp_name, role, salary)
VALUES (102, 'Rohan', 'JRDEV', 60000);

-- Several rows in one statement
INSERT INTO employee (emp_id, emp_name, role, salary)
VALUES
    (103, 'Meera',  'JRDEV', 45000),
    (104, 'Prasad', 'TESTR', 42000);

SELECT * FROM employee;
SELECT emp_name, salary FROM employee;

-- Without a constraint, MySQL accepts a duplicate record
INSERT INTO employee (emp_id, emp_name, role, salary)
VALUES (101, 'Anuj', 'SRDEV', 50000);

SELECT * FROM employee;
