CREATE VIEW ActiveEmp AS
SELECT * FROM Employee
WHERE emp_status = 'Active';


-- HR wants a reusable View to generate a department-wise salary report.

-- Create a View named DepartmentSalaryReport.
-- Display:
-- - Department ID
-- - Total active employees
-- - Total monthly payroll
-- - Average monthly salary
-- - Highest salary
-- - Lowest salary
-- Conditions:
-- - Consider only active employees.
-- - Include only departments whose total monthly payroll exceeds ₹60,000.
-- - Round the average monthly salary to two decimal places.
-- - Use our existing Employee table.
-- After creating the View:
-- 1. Fetch all records from the View.
-- 2. Fetch only departments whose average salary exceeds ₹80,000.
-- 3. Display those results in descending order of monthly payroll.
-- 4. Display the saved View definition.

CREATE VIEW DepartmentReport AS SELECT * , SUM(emp_salary) OVER(PARTITION BY dept_id) AS `Monthly Payroll` FROM Employee WHERE emp_status = 'Active';
CREATE VIEW DepartmentSalaryReport AS SELECT * FROM DepartmentReport WHERE `Monthly Payroll` > 60000;

SELECT dept_id, COUNT(*) AS `Total Active Employee`, `Monthly Payroll` AS `Total Monthly Payroll`, ROUND(AVG(emp_salary),2) AS `Average Salary`, MAX(emp_salary) AS `Highest Salart`, MIN(emp_salary) AS `Lowest Salary` FROM DepartmentSalaryReport;  


CREATE OR REPLACE VIEW DepartmentSalaryReport AS
SELECT
    dept_id,
    COUNT(*) AS `Total Active Employee`,
    SUM(emp_salary) AS `Total Monthly Payroll`,
    ROUND(AVG(emp_salary), 2) AS `Average Salary`,
    MAX(emp_salary) AS `Highest Salary`,
    MIN(emp_salary) AS `Lowest Salary`
FROM Employee
WHERE emp_status = 'Active'
GROUP BY dept_id
HAVING SUM(emp_salary) > 60000;

ALTER VIEW ActiveEmployees AS
SELECT * FROM Employee
WHERE emp_status = 'Active'
AND emp_salary > 50000;


CREATE OR REPLACE VIEW ActiveEmployees AS
SELECT * FROM Employee
WHERE emp_status = 'Active'
AND emp_salary > 80000;

CREATE INDEX idx_emp_name
ON Employee(emp_name);

CREATE INDEX index_name
ON table_name(column_name);

SHOW INDEX FROM Employee;

DROP INDEX idx_emp_name ON Employee;