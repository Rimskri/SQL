-- Your Task 1 — HR Eligibility Report
-- Find the total number of employees who:
-- - Are Active.
-- - Have at least 3 years of experience.
-- - Earn more than ₹30,000.
-- - Belong to departments 2, 4 or 6.
-- Display the result as Eligible Employees.

SELECT COUNT(*) AS `Eligible Employees` FROM Employee WHERE emp_status = 'Active' AND emp_experience >=3 AND emp_salary > 30000 AND dept_id IN (2,4,6); 

-- Your Task 2 — Combined Revision
-- HR wants a report containing:
-- - Total number of eligible employees.
-- - Number of eligible employees who have provided their age.
-- - Number of unique departments those employees belong to.
-- Eligibility conditions:
-- - Active employees only.
-- - Salary between ₹25,000 and ₹80,000.
-- - Experience of at least 2 years.
-- - Name starts with either A or R.
-- - Department is neither 3 nor 5.
-- Write everything in one SELECT query, with proper aliases.


SELECT COUNT(*) AS `Eligible Employee` , COUNT(emp_age) AS `Age`, COUNT(DISTINCT dept_id) AS `Departments Total` FROM Employee WHERE emp_status = 'Active' AND emp_salary BETWEEN 25000 AND 80000 AND emp_experience >=2 AND (emp_name LIKE 'A%' OR emp_name LIKE 'R%') AND dept_id NOT IN (2,5);


-- Task 3 — Missing Information Audit
-- HR wants to identify incomplete employee profiles.

-- Using a single query, display:
-- - Total number of Active employees.
-- - Number of Active employees whose age is provided.
-- - Number of Active employees whose age is missing.
-- - Total number of unique departments among Active employees.

-- in below example we subtract the value from total becasue the sql count does not count the null value so you will get the main one
SELECT
    COUNT(*) AS `Total Employees`,
    COUNT(emp_age) AS `Provided Age`,
    COUNT(*) - COUNT(emp_age) AS `Age NULL Count`,
    COUNT(DISTINCT dept_id) AS `Total Departments`
FROM Employee
WHERE emp_status = 'Active';

-- Task — Annual Payroll Budget
-- The finance department wants to generate a payroll report for employees who:
-- - Are Active.
-- - Have at least 3 years of experience.
-- - Belong to departments 1, 3 or 5.
-- Calculate and display:
-- 1. Total eligible employees.
-- 2. Total monthly salary of eligible employees.
-- 3. Total annual salary.
-- 4. Total annual salary after a 15% increment.
-- Use COALESCE() to display 0 if the salary total is NULL.

SELECT
    COUNT(*) AS `Eligible Employees`,
    COALESCE(SUM(emp_salary), 0) AS `Monthly Payroll`,
    COALESCE(SUM(emp_salary * 12), 0) AS `Annual Payroll`,
    COALESCE(SUM(emp_salary * 12 * 1.15), 0) AS `Revised Annual Payroll`
FROM Employee
WHERE emp_status = 'Active'
    AND emp_experience >= 3
    AND dept_id IN (1,3,5);



-- SUM — Task 2 (Conditional Aggregation)
-- The finance department wants a salary report showing the following information in a single row:

-- Total monthly salary of Active employees.

-- Total monthly salary of Inactive employees.

-- Total annual salary of all employees.

-- Total number of employees earning more than ₹50,000.

SELECT SUM(CASE WHEN emp_status = 'Active' THEN emp_salary END) AS `Active Employee Salary`, SUM(CASE WHEN emp_status = 'Inactive' THEN emp_salary END) AS `Inactive Employee Salary`, SUM(emp_salary*12) AS `Annual Salary`, COUNT(CASE WHEN emp_salary>50000 THEN '*' END) AS `Employee Total` FROM Employee;


-- Task 1 — Employee Analytics Report
-- For Active employees only, display:
-- - Total number of employees.
-- - Average monthly salary.
-- - Average annual salary.
-- - Average age.
-- - Average years of experience.
-- Exclude employees belonging to departments 2 and 6.

SELECT COUNT(*) AS `Employee` , AVG(emp_Salary) AS `Average Monthly Salary` , AVG(emp_salary * 12) AS `Average Annual Salary` , AVG(emp_age) AS `Age` , AVG(emp_experience) FROM Employee WHERE emp_status = 'Active' AND dept_id NOT IN(2,6);

-- VG — Task 2
-- HR wants to compare the salaries of Active and Inactive employees.

-- Using a single query, display:
-- - Average salary of Active employees.
-- - Average salary of Inactive employees.
-- - Overall average salary.
-- - Average salary of employees whose experience is at least 3 years.
-- - Total number of employees earning more than ₹50,000.

SELECT ROUND(AVG(CASE WHEN emp_status = 'Active' THEN emp_salary END)) AS `Active Salary`,  ROUND(AVG(CASE WHEN emp_status = 'Inactive' THEN emp_salary END)) AS `Inactive Salary`, AVG(emp_Salary) AS `OVerall Salary`, AVG(CASE WHEN emp_experience >= 3 THEN emp_salary END) AS `Average Salary experiece more than 3`, COUNT(CASE WHEN emp_salary>50000 THEN '*' END) AS `more than 50k` FROM Employee;

SELECT
    MAX(emp_salary) AS `Highest Salary`,
    MIN(emp_salary) AS `Lowest Salary`,
    MAX(emp_experience) AS `Highest Experience`,
    MIN(emp_experience) AS `Lowest Experience`,
    MAX(emp_age) AS `Oldest Age`,
    MIN(emp_age) AS `Youngest Age`
FROM Employee
WHERE emp_status = 'Active';


-- -- 
-- GROUP BY — Task 1: Department-wise Employee Report
-- HR wants to generate a report for each department.

-- Display:

-- Department ID.

-- Total number of employees.

-- Total monthly salary.

-- Average monthly salary.

-- Highest salary.

-- Lowest salary.

-- Sort the results by total monthly salary from highest to lowest.

SELECT dept_id AS `Department ID`, COUNT(*) AS `Employee Total` , SUM(emp_salary) AS `Monthly Salary`, AVG(emp_salary) AS `Average Salary`, MAX(emp_salary) AS `Maximum Salary`, MIN(emp_salary) AS `Minimum Salary` FROM Employee GROUP BY dept_id ORDER BY `Monthly Salary` DESC ;

-- GROUP BY — Task 2
-- HR wants to generate a department-wise report for eligible employees.

-- Conditions:
-- - Only Active employees.
-- - Experience of at least 2 years.
-- - Age between 24 and 45.
-- - Exclude department 3.
-- Display:
-- - Department ID.
-- - Total employees.
-- - Total annual salary.
-- - Average monthly salary (rounded to two decimal places).
-- - Highest experience.
-- Sort by total annual salary in descending order and display only the top two departments.

SELECT dept_id AS `Department ID`, COUNT(*) AS `Employee Total` , SUM(emp_salary*12) AS `Annual Salary`, Round(AVG(emp_salary),2) AS `Average Monthly Salary`, MAX(emp_experience) AS `Highest experience` FROM Employee WHERE emp_status = 'Active' AND emp_Experience >= 2 AND emp_age BETWEEN 24 AND 45 AND dept_id <> 3 GROUP BY dept_id ORDER BY `Annual Salary` DESC LIMIT 2;

-- Task 3
-- Generate a department-wise and status-wise payroll report.

-- Display:
-- - Department ID.
-- - Employee status.
-- - Total employees.
-- - Total monthly salary.
-- - Average monthly salary.
-- Include only employees earning between ₹30,000 and ₹1,20,000.

-- Sort by department ID in ascending order and total monthly salary in descending order within each department.

SELECT
    dept_id AS `Department ID`,
    emp_status AS `Employee Status`,
    COUNT(*) AS `Total Employees`,
    SUM(emp_salary) AS `Monthly Salary`,
    ROUND(AVG(emp_salary), 2) AS `Average Salary`
FROM Employee
WHERE emp_salary BETWEEN 30000 AND 120000
GROUP BY dept_id, emp_status
ORDER BY dept_id ASC, `Monthly Salary` DESC;

SELECT emp_experience, COUNT(*) AS total
FROM Employee
GROUP BY emp_experience;

-- Suppose HR wants to classify employees as Junior, Mid-Level and Senior.
-- But your table doesn't have an employee category column.

SELECT emp_name, emp_experience,
    CASE
        WHEN emp_experience IS NULL THEN 'Unknown'
        WHEN emp_experience < 2 THEN 'Junior'
        WHEN emp_experience < 4 THEN 'Mid-Level'
        ELSE 'Senior'
    END AS category
FROM Employee;

SELECT
    CASE
        WHEN emp_experience IS NULL THEN 'Unknown'
        WHEN emp_experience < 2 THEN 'Junior'
        WHEN emp_experience < 4 THEN 'Mid-Level'
        ELSE 'Senior'
    END AS category,
    COUNT(*) AS total_employees,
    ROUND(AVG(emp_salary), 2) AS average_salary
FROM Employee
GROUP BY category;

-- The HR department wants to categorize employees based on their monthly salary.
-- Salary range	Category
-- Below ₹40,000	Low Salary
-- ₹40,000 to below ₹80,000	Medium Salary
-- ₹80,000 and above	High Salary
-- NULL	Unknown
-- Display:
-- - Salary category.
-- - Total employees in each category.
-- - Total monthly salary.
-- - Average monthly salary rounded to two decimal places.
-- Sort by total monthly salary in descending order.

SELECT
CASE
WHEN emp_salary IS NULL THEN 'Unknown'
WHEN emp_salary <40000 THEN 'Low Salary'
WHEN emp_salary >=40000 AND emp_salary<80000 THEN 'Medium Salary'
WHEN emp_salary >=80000 THEN 'High Salary'
END
AS 'Salary Category', COUNT(*) AS `Total Employee`, SUM(emp_salary) AS `Monthly Salary`,
ROUND(SUM(emp_salary),2) AS `Average Salary` FROM Employee GROUP BY 'Salary Category' ORDER BY 'Salary Category' DESC;

SELECT
    CASE
        WHEN emp_salary IS NULL THEN 'Unknown'
        WHEN emp_salary < 40000 THEN 'Low Salary'
        WHEN emp_salary >= 40000 AND emp_salary < 80000 THEN 'Medium Salary'
        WHEN emp_salary >= 80000 THEN 'High Salary'
    END AS `Salary Category`,
    COUNT(*) AS `Total Employees`,
    SUM(emp_salary) AS `Monthly Salary`,
    ROUND(AVG(emp_salary), 2) AS `Average Salary`
FROM Employee
GROUP BY `Salary Category`
ORDER BY `Monthly Salary` DESC;