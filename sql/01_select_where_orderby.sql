-- =====================================================
-- File   : 01_select_where_orderby.sql
-- Topic  : SELECT, WHERE, ORDER BY, BETWEEN, NULL, LIMIT, DISTINCT
-- =====================================================

USE practice;


-- -----------------------------------------------------
-- SQL #1: Employees with salary > 50,000
-- Result: 7 rows (Ravi = 50000 not included, > means strictly greater)
-- -----------------------------------------------------
SELECT * FROM employee WHERE salary > 50000;


-- =====================================================
-- SET A
-- =====================================================

-- A1: Only name and salary of all employees
-- Result: 10 rows, 2 columns
SELECT name, salary FROM employee;

-- A2: Dept 1 employees with salary > 50,000 (AND = both conditions true)
-- Result: 3 rows (Amit, Priya, Anil)
SELECT * FROM employee WHERE dept_id = 1 AND salary > 50000;

-- A3: All employees, highest salary first
-- Result: Amit on top, Kavya at bottom
SELECT * FROM employee ORDER BY salary DESC;


-- =====================================================
-- SET B
-- =====================================================

-- B1: Employees in dept 2 OR dept 4 (OR = any one condition true)
-- FIXED: first attempt used dept 1 instead of dept 2
-- Result: 4 rows (Arjun, Kavya, Ankita, Ravi)
SELECT * FROM employee WHERE dept_id = 2 OR dept_id = 4;

-- B2: Salary < 60,000, sorted by name A-Z (ASC is default)
-- Result: Anil, Arjun, Kavya, Ravi
SELECT * FROM employee WHERE salary < 60000 ORDER BY name ASC;

-- B3: Name, salary, join_date sorted by oldest join date first
-- Result: Rahul (2018) on top, Kavya (2024) at bottom
SELECT name, salary, join_date FROM employee ORDER BY join_date ASC;


-- -----------------------------------------------------
-- SQL #3: Employees who joined between 1 Jan 2021 and 31 Dec 2023
-- Dates go in quotes as 'YYYY-MM-DD'. BETWEEN includes both ends.
-- FIXED: first attempt used '2021-01-02' (would miss anyone who joined on 1 Jan)
-- Result: 6 rows
-- -----------------------------------------------------
SELECT * FROM employee WHERE join_date BETWEEN '2021-01-01' AND '2023-12-31';


-- =====================================================
-- SET C
-- =====================================================

-- C1: Employees with no department
-- Use IS NULL (= NULL never works, always 0 rows)
-- Result: 1 row (Divya)
SELECT * FROM employee WHERE dept_id IS NULL;

-- C2: Salary between 50,000 and 70,000 (both included), highest first
-- Result: Priya, Divya, Anil, Ravi
SELECT * FROM employee WHERE salary BETWEEN 50000 AND 70000 ORDER BY salary DESC;

-- C3: Top 3 highest paid (LIMIT goes at the end)
-- Note: Sneha and Ankita both earn 72000 - only one appears (tie)
-- Tie-breaker: ORDER BY salary DESC, name ASC
-- Result: Amit, Rahul, Sneha
SELECT * FROM employee ORDER BY salary DESC LIMIT 3;


-- -----------------------------------------------------
-- SQL #4: Distinct department IDs (no repeats)
-- Result: 5 rows (NULL, 1, 2, 3, 4) - dept 5 missing as no employee in it
-- -----------------------------------------------------
SELECT DISTINCT dept_id FROM employee;


-- =====================================================
-- SET D
-- =====================================================

-- D1: Employees NOT in dept 1
-- Result: 6 rows. Divya (NULL) is NOT included!
-- Reason: NULL != 1 gives "unknown", not true, so the row is dropped
-- To include NULL rows: WHERE dept_id != 1 OR dept_id IS NULL
SELECT * FROM employee WHERE dept_id != 1;

-- D2: Employees with no manager
-- Result: 1 row (Amit)
select * from employee where manager_id IS NULL;

-- D3: Sort by dept_id, then salary highest first inside each dept
-- In MySQL, NULL comes first in ASC order
-- Result: Divya first, then dept 1 (Amit, Priya, Anil), dept 2...
SELECT * FROM employee ORDER BY dept_id ASC, salary DESC;