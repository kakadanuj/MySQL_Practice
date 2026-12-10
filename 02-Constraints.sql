-- 02 | Constraints and keys
-- Topics: PRIMARY KEY, AUTO_INCREMENT, NOT NULL, UNIQUE, CHECK, DEFAULT,
--         FOREIGN KEY, DELETE, TRUNCATE, DROP
-- Statements that cause an error are commented out, with the error code.
-- Uncomment one at a time to see the error yourself.

CREATE DATABASE IF NOT EXISTS mysql_practice;
USE mysql_practice;

DROP TABLE IF EXISTS employee_fk;
DROP TABLE IF EXISTS department;
DROP TABLE IF EXISTS emp_pk;
DROP TABLE IF EXISTS emp_auto;
DROP TABLE IF EXISTS emp_notnull;
DROP TABLE IF EXISTS emp_unique;
DROP TABLE IF EXISTS emp_check;
DROP TABLE IF EXISTS emp_default;

-- ---------------------------------------------------------------
-- PRIMARY KEY: unique, never NULL
-- ---------------------------------------------------------------
CREATE TABLE emp_pk (
    emp_id   INT PRIMARY KEY,
    emp_name VARCHAR(20),
    role     VARCHAR(20),
    salary   DECIMAL(10,2)
);

INSERT INTO emp_pk VALUES (101, 'Anuj', 'PYTHON', 50000);

-- Error 1062: Duplicate entry '101' for key 'emp_pk.PRIMARY'
-- INSERT INTO emp_pk VALUES (101, 'Rohan', 'DA', 40000);

-- ---------------------------------------------------------------
-- AUTO_INCREMENT: MySQL generates the id
-- ---------------------------------------------------------------
CREATE TABLE emp_auto (
    emp_id   INT PRIMARY KEY AUTO_INCREMENT,
    emp_name VARCHAR(20),
    role     VARCHAR(20),
    salary   DECIMAL(10,2)
);

INSERT INTO emp_auto (emp_name, role, salary) VALUES ('Rohan', 'DA', 40000);
INSERT INTO emp_auto (emp_name, role, salary) VALUES ('Anuj', 'PYTHON', 60000);
SELECT * FROM emp_auto;

DELETE FROM emp_auto WHERE emp_id = 1;
DELETE FROM emp_auto WHERE emp_id = 2;

-- The counter does not restart from 1 after deleting rows; this row gets id 3
INSERT INTO emp_auto (emp_name, role, salary) VALUES ('Meera', 'PYTHON', 55000);
SELECT * FROM emp_auto;

-- ---------------------------------------------------------------
-- NOT NULL
-- ---------------------------------------------------------------
CREATE TABLE emp_notnull (
    emp_id   INT PRIMARY KEY,
    emp_name VARCHAR(20),
    project  VARCHAR(20) NOT NULL,
    role     VARCHAR(20),
    salary   DECIMAL(10,2)
);

INSERT INTO emp_notnull (emp_id, emp_name, project, role, salary)
VALUES (101, 'Rohan', 'NMC', 'PYTHON', 60000);

-- An empty string is allowed because it is not NULL
INSERT INTO emp_notnull (emp_id, emp_name, project, role, salary)
VALUES (102, 'Rohan', '', 'PYTHON', 60000);

-- Error 1364: Field 'project' doesn't have a default value
-- INSERT INTO emp_notnull (emp_id, emp_name, role, salary)
-- VALUES (103, 'Anuj', 'PYTHON', 60000);

SELECT * FROM emp_notnull;

-- ---------------------------------------------------------------
-- UNIQUE: no duplicate non-NULL values
-- ---------------------------------------------------------------
CREATE TABLE emp_unique (
    emp_id   INT PRIMARY KEY,
    emp_name VARCHAR(20),
    project  VARCHAR(20) UNIQUE,
    role     VARCHAR(20),
    salary   DECIMAL(10,2)
);

INSERT INTO emp_unique VALUES (101, 'Anuj', 'NMC', 'PYTHON', 60000);

-- Error 1062: Duplicate entry 'NMC' for key 'emp_unique.project'
-- INSERT INTO emp_unique VALUES (102, 'Rohan', 'NMC', 'PYTHON', 60000);

INSERT INTO emp_unique VALUES (102, 'Rohan', 'Recovery', 'PYTHON', 60000);

-- ---------------------------------------------------------------
-- CHECK: the value must satisfy a condition
-- ---------------------------------------------------------------
CREATE TABLE emp_check (
    emp_id   INT PRIMARY KEY,
    emp_name VARCHAR(20),
    age      INT CHECK (age > 18),
    project  VARCHAR(20) UNIQUE,
    role     VARCHAR(20),
    salary   DECIMAL(10,2)
);

-- Error 3819: Check constraint 'emp_check_chk_1' is violated (age 18 is not > 18)
-- INSERT INTO emp_check VALUES (102, 'Rohan', 18, 'Recovery', 'PYTHON', 60000);

INSERT INTO emp_check VALUES (102, 'Rohan', 19, 'Recovery', 'PYTHON', 60000);

-- ---------------------------------------------------------------
-- DEFAULT: used when the column is left out of the INSERT
-- ---------------------------------------------------------------
CREATE TABLE emp_default (
    emp_id   INT PRIMARY KEY,
    emp_name VARCHAR(20),
    age      INT CHECK (age > 18),
    project  VARCHAR(20) DEFAULT 'Demo Project',
    role     VARCHAR(20),
    salary   DECIMAL(10,2)
);

INSERT INTO emp_default (emp_id, emp_name, age, role, salary)
VALUES (102, 'Rohan', 19, 'PYTHON', 60000);

SELECT * FROM emp_default;

-- ---------------------------------------------------------------
-- FOREIGN KEY: a child row must point to an existing parent row
-- ---------------------------------------------------------------
CREATE TABLE department (
    dept_id   INT PRIMARY KEY,
    dept_name VARCHAR(20)
);

INSERT INTO department VALUES (1, 'DEV'), (2, 'TEST'), (3, 'DA');

CREATE TABLE employee_fk (
    emp_id   INT PRIMARY KEY,
    emp_name VARCHAR(20),
    mob_no   VARCHAR(15) UNIQUE,      -- VARCHAR, not INT, for phone numbers
    dept_id  INT,
    FOREIGN KEY (dept_id) REFERENCES department(dept_id)
);

INSERT INTO employee_fk (emp_id, emp_name, mob_no, dept_id)
VALUES (1, 'Anuj', '9000000001', 2);

-- Error 1452: Cannot add or update a child row: a foreign key constraint fails
-- (dept_id 5 does not exist in department)
-- INSERT INTO employee_fk (emp_id, emp_name, mob_no, dept_id)
-- VALUES (2, 'Rohan', '9000000002', 5);

-- Several employees can belong to the same department
INSERT INTO employee_fk (emp_id, emp_name, mob_no, dept_id)
VALUES (2, 'Meera', '9000000002', 2);

SELECT * FROM employee_fk;

-- ---------------------------------------------------------------
-- DELETE vs TRUNCATE vs DROP
-- ---------------------------------------------------------------
-- DELETE removes selected rows (use WHERE) and keeps the table
DELETE FROM employee_fk WHERE emp_id = 2;

-- Error 1701: Cannot truncate a table referenced in a foreign key constraint
-- TRUNCATE TABLE department;

-- TRUNCATE removes all rows, keeps the table, resets AUTO_INCREMENT
TRUNCATE TABLE emp_auto;

-- DROP removes the table itself
DROP TABLE emp_pk;
