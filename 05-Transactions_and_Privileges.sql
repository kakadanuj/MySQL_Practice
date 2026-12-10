-- 05 | Transactions and user privileges
-- Topics: START TRANSACTION, COMMIT, ROLLBACK, SAVEPOINT, CREATE USER, GRANT,
--         REVOKE, SHOW GRANTS
-- Transactions need a transactional engine such as InnoDB (the default).
-- The user section needs an account that can create users, for example root.

CREATE DATABASE IF NOT EXISTS mysql_practice;
USE mysql_practice;

DROP TABLE IF EXISTS employees;

CREATE TABLE employees (
    emp_id   INT PRIMARY KEY,
    emp_name VARCHAR(20),
    salary   DECIMAL(10,2)
) ENGINE = InnoDB;

INSERT INTO employees VALUES
    (1001, 'Anuj',   70000),
    (1002, 'Rohan',  65000),
    (1003, 'Meera',  42000),
    (1004, 'Prasad', 38000),
    (1005, 'Abhi',   45000);

-- ---------------------------------------------------------------
-- COMMIT saves the changes permanently
-- ---------------------------------------------------------------
START TRANSACTION;
UPDATE employees SET salary = 72500 WHERE emp_id = 1001;
COMMIT;

SELECT * FROM employees;

-- ---------------------------------------------------------------
-- ROLLBACK cancels changes that were not committed
-- ---------------------------------------------------------------
START TRANSACTION;
DELETE FROM employees WHERE emp_id = 1005;
SELECT * FROM employees;        -- Abhi is gone inside the transaction
ROLLBACK;
SELECT * FROM employees;        -- Abhi is back

-- ---------------------------------------------------------------
-- SAVEPOINT: roll back only part of a transaction
-- ---------------------------------------------------------------
START TRANSACTION;

DELETE FROM employees WHERE emp_id = 1005;
SAVEPOINT sp1;

DELETE FROM employees WHERE emp_id = 1004;
SAVEPOINT sp2;

DELETE FROM employees WHERE emp_id = 1003;

ROLLBACK TO sp2;                -- brings back 1003 only
SELECT * FROM employees;        -- 1004 and 1005 are still deleted

ROLLBACK;                       -- cancel everything that was not committed
SELECT * FROM employees;

-- ROLLBACK cannot undo a change after COMMIT.

-- ---------------------------------------------------------------
-- Users and privileges (use a strong password in real projects)
-- ---------------------------------------------------------------
DROP USER IF EXISTS 'practice_user'@'localhost';

CREATE USER 'practice_user'@'localhost' IDENTIFIED BY 'your_password_here';

GRANT SELECT ON mysql_practice.employees TO 'practice_user'@'localhost';
GRANT SELECT, DELETE ON mysql_practice.employees TO 'practice_user'@'localhost';
GRANT UPDATE ON mysql_practice.employees TO 'practice_user'@'localhost';

SHOW GRANTS FOR 'practice_user'@'localhost';

REVOKE UPDATE ON mysql_practice.employees FROM 'practice_user'@'localhost';

SHOW GRANTS FOR 'practice_user'@'localhost';

SELECT USER();

-- Clean up the practice account
DROP USER 'practice_user'@'localhost';
