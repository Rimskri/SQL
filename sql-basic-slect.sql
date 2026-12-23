-- Retrieve all data from the database
SELECT * FROM Employees;

ALTER TABLE Employees RENAME TO Employee;

SELECT emp_id, emp_name, emp_salary, emp_experience, dept_id FROM Employee;

-- USING AS ALias
SELECT emp_id AS `Employee ID`, emp_name AS `Employee Name`, emp_salary AS `Employee Salary`, emp_experience AS `Employee Experience`, dept_id AS `Employee Department` FROM Employee;


SELECT emp_name, emp_salary AS `Monthly Salary`, emp_salary*12 AS `PER ANUM` FROM Employee WHERE dept_id = 6;

-- USING WHERE CLause
SELECT emp_name, emp_salary, emp_experience, dept_id
FROM Employee
WHERE emp_salary BETWEEN 30000 AND 80000
AND emp_experience >= 3
AND emp_status = 'Active'
AND dept_id IN (2, 4, 6);

-- Like means search anywhere or something like that
SELECT * FROM Employee WHERE emp_name LIKE '%ri%' AND emp_salary>=30000 AND emp_status = 'Active';

SELECT * FROM Employee WHERE (emp_name LIKE 'A%' OR emp_name LIKE 'R%') AND emp_email LIKE '%@gmail.com' AND emp_experience >=2;

-- Secpnd character is a
SELECT * FROM Employee WHERE emp_name LIKE '_a' AND emp_status = 'Active' AND emp_experience BETWEEN 2 AND 5;

-- ORDER BY Condition
SELECT emp_id, emp_name, emp_salary FROM Employee ORDER BY emp_salary DESC;

SELECT emp_name AS `Employee Name` , emp_salary AS `Salary` , emp_experience AS `Experience` FROM Employee WHERE emp_salary >= 30000 AND emp_status = 'Active' ORDER BY emp_salary DESC;

SELECT emp_name AS `Employee Name` , emp_salary AS `Salary` , emp_experience AS `Experience` FROM Employee ORDER BY emp_salary DESC , emp_experience DESC , emp_name ASC;

-- Linmti nad offset
SELECT * FROM Employee LIMIT 5;

-- OFFSET 
SELECT * FROM Employee LIMIT 2 OFFSET 2;

-- The HR department wants to display the three highest-paid active employees on its dashboard.

SELECT emp_name, emp_salary, emp_experience FROM Employee WHERE emp_status = 'Active' ORDER BY emp_salary DESC LIMIT 3;

--An HR dashboard displays 20 employees per page.

SELECT emp_id, emp_name, emp_salary, emp_status
FROM Employees
ORDER BY emp_id ASC
LIMIT 20 OFFSET 60;

-- Find the second-highest distinct salary.
SELECT DISTINCT emp_salary AS `Salary` FROM Employee ORDER BY emp_salary DESC LIMIT 1 OFFSET 1; 

-- Step	Result
-- Original salaries	80000, 80000, 65000, 50000, 45000
-- DISTINCT	80000, 65000, 50000, 45000
-- ORDER BY DESC	80000, 65000, 50000, 45000
-- OFFSET 1	65000, 50000, 45000
-- LIMIT 1	65000

-- Find the fifth-highest distinct salary among active employees.

SELECT DISTINCT emp_salary AS `Salary` FROM Employee WHERE emp_status = 'Active' ORDER BY emp_salary DESC LIMIT 1 OFFSET 4; 

-- Retrieve employees who:
- Have a missing age or missing experience.
- Are active employees.
SELECT emp_id, emp_name, emp_age, emp_experience FROM Employee WHERE (emp_age IS NULL OR emp_experience IS NULL) AND emp_status = 'Active';

-- Coalece use
-- Your HR department wants to generate a report without displaying NULL values.
-- SUppose it use in ecommerce there ae discounterd price but actually there nothing discount then it do like instead of show null it show atleast original price this is the purpose normally use

SELECT emp_name As `Employee_Name`, COALESCE(emp_age, 'UNKNOWN') AS `Age` , COALESCE(emp_experience, 0) AS `Experience` FROM Employee;

-- Retrieve active employees whose salary is between ₹30,000 and ₹80,000 and experience is at least 3 years.

SELECT emp_name AS `Employee Name`, emp_salary AS `Salary`, emp_salary * 12 AS `Annual Salary`, emp_experience AS `Experience` FROM Employee WHERE emp_salary Between 30000 AND 80000 AND emp_experience >=3;

-- Retrieve employees whose names start with A or R, whose emails end with @gmail.com, and whose experience is at least 2 years.

SELECT  emp_name AS `Employee Name` FROM Employee WHERE (emp_name LIKE 'A%' OR emp_name LIKE 'R%');

-- The HR department wants to generate a report of Active employees who earn between ₹35,000 and ₹90,000 but do not belong to departments 2 and 5.

Display their name, monthly salary, annual salary after a 15% increment, and age (display Unknown if age is NULL).

Sort by revised annual salary from highest to lowest and display the 4th to 8th records.

Write the SQL query.

SELECT emp_name AS `Employee Name`, emp_salary AS `Salary`, emp_salary * 1.15 * 12 AS `Revised Annual Salary`, emp_experience AS `Experience`, IFNULL(emp_age,'Unknown') AS `Age` FROM Employee  WHERE emp_status = 'Active' AND emp_salary BETWEEN 35000 AND 90000 AND dept_id NOT IN (2,5) ORDER BY `Revised Annual Salary` DESC LIMIT 5 OFFSET 3;

-- Question 2 — HR Recruitment Report
-- Find employees whose names contain exactly five characters, whose email addresses do not end with @gmail.com, and who have at least 2 years of experience.

-- Include only employees whose age is either NULL or between 25 and 35.

-- Display employee name, email, age and salary. Sort by experience in descending order, and if experience is equal, sort by salary in ascending order.

SELECT emp_name, emp_email, emp_age, emp_salary
FROM Employee
WHERE emp_name LIKE '_____'
    AND emp_email NOT LIKE '%@gmail.com'
    AND emp_experience >= 2
    AND (emp_age IS NULL OR emp_age BETWEEN 25 AND 35)
ORDER BY emp_experience DESC, emp_salary ASC;


-- Question 3 — Salary Audit Report
-- HR wants to find the fourth-lowest unique salary among employees who:
-- - Are either Active or Inactive.
-- - Do not belong to departments 3 and 6.
-- - Have at least 2 years of experience.
-- - Have a salary outside the range of ₹25,000–₹40,000.
-- Display only the salary.

-- Write the SQL query.

SELECT DISTINCT emp_salary
FROM Employee
WHERE emp_status IN ('Active', 'Inactive')
AND dept_id NOT IN (3,6)
AND emp_experience >= 2
AND emp_salary NOT BETWEEN 25000 AND 40000
ORDER BY emp_salary ASC LIMIT 1 OFFSET 3 ;