-- =====================================================
-- 00_setup.sql : Practice database setup + lessons
-- =====================================================


-- ===== PART 1: SETUP =====

CREATE DATABASE IF NOT EXISTS practice;
USE practice;

-- Department table
CREATE TABLE department (
                            dept_id   INT PRIMARY KEY,
                            dept_name VARCHAR(50) NOT NULL UNIQUE
);

-- Employee table
CREATE TABLE employee (
                          emp_id     INT PRIMARY KEY,
                          name       VARCHAR(50) NOT NULL,
                          email      VARCHAR(100),
                          salary     DECIMAL(10,2) CHECK (salary > 0),
                          join_date  DATE,
                          dept_id    INT,
                          manager_id INT,
                          FOREIGN KEY (dept_id) REFERENCES department(dept_id)
);

-- Department data
INSERT INTO department VALUES
                           (1, 'IT'),
                           (2, 'HR'),
                           (3, 'Finance'),
                           (4, 'Sales'),
                           (5, 'Marketing');

-- Employee data
INSERT INTO employee VALUES
                         (1, 'Amit',   'amit@mail.com',   90000, '2020-01-15', 1,    NULL),
                         (2, 'Priya',  'priya@mail.com',  65000, '2021-03-10', 1,    1),
                         (3, 'Arjun',  'arjun@mail.com',  48000, '2022-07-01', 2,    1),
                         (4, 'Sneha',  'sneha@mail.com',  72000, '2019-11-20', 3,    1),
                         (5, 'Anil',   'anil@mail.com',   55000, '2023-02-05', 1,    2),
                         (6, 'Kavya',  'kavya@mail.com',  40000, '2024-06-18', 2,    3),
                         (7, 'Rahul',  'rahul@mail.com',  85000, '2018-09-09', 3,    4),
                         (8, 'Divya',  'priya@mail.com',  60000, '2022-12-12', NULL, 2),
                         (9, 'Ankita', 'ankita@mail.com', 72000, '2021-08-25', 4,    4),
                         (10,'Ravi',   'ravi@mail.com',   50000, '2023-10-01', 4,    9);

-- Check
SELECT * FROM department ORDER BY dept_id;
SELECT * FROM employee ORDER BY emp_id;


-- ===== PART 2: LESSONS I LEARNED =====

-- 1. Every statement must end with ;  (missing ; gave Error 1064)

-- 2. "dept_id INT REFERENCES department(dept_id)" written on the same line
--    is IGNORED in MySQL 8.0. Write FOREIGN KEY on a separate line.

-- 3. Check a table's real structure:
--    SHOW CREATE TABLE employee;

-- 4. Add a foreign key to an existing table:
--    ALTER TABLE employee ADD FOREIGN KEY (dept_id) REFERENCES department(dept_id);
--    If existing data breaks the rule -> Error 1452. Fix the data first.

-- 5. Find rows with a wrong dept_id:
--    SELECT * FROM employee
--    WHERE dept_id IS NOT NULL
--      AND dept_id NOT IN (SELECT dept_id FROM department);

-- 6. Without ORDER BY, rows can come in any order.