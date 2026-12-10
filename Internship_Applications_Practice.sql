-- Practice: internship_applications (sample data with made-up names)
-- Run in the MySQL Command Line Client or MySQL Workbench

CREATE DATABASE IF NOT EXISTS internship_applications;
USE internship_applications;

DROP TABLE IF EXISTS internship_applications;

CREATE TABLE internship_applications (
    application_id INT PRIMARY KEY,
    student_name   VARCHAR(100),
    company_name   VARCHAR(100),
    role           VARCHAR(50),
    apply_date     DATE,
    status         VARCHAR(20)
);

SELECT * FROM internship_applications;      -- Empty set

INSERT INTO internship_applications
(application_id, student_name, company_name, role, apply_date, status)
VALUES
(1, 'Anuj',   'TCS',       'Python Developer', '2026-08-01', 'Selected'),
(2, 'Prasad', 'Wipro',     'Web Developer',    '2026-08-02', 'Applied'),
(3, 'Abhi',   'Cognizant', 'Web Developer',    '2026-08-02', 'Selected');

SELECT * FROM internship_applications;

-- Selected columns
SELECT student_name, company_name, role, status
FROM internship_applications;

-- GROUP BY with an aggregate function
SELECT status, COUNT(*) AS total
FROM internship_applications
GROUP BY status
ORDER BY status;

-- Filtering
SELECT student_name, role
FROM internship_applications
WHERE status = 'Selected';
