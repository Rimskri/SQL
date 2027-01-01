-- HR wants to identify active employees whose salaries are higher than their respective department's average salary.
-- Display:
-- - Employee ID
-- - Employee name
-- - Department ID
-- - Employee salary
-- - Department average salary
-- - Difference between employee salary and department average salary
-- Conditions:
-- - Consider all employees when calculating the department average salary.
-- - Display only active employees.
-- - Employee salary must be greater than their department's average salary.
-- - Round the average salary and salary difference to two decimal places.
-- - Sort by salary difference in descending order.
-- - Do not manually enter any salary values.
-- - Use a single CTE.

WITH EmployeeSalary AS (
    SELECT *,
        AVG(emp_salary) OVER (PARTITION BY dept_id) AS dept_avg
    FROM Employee
),

ActiveEmployees AS (
    SELECT *
    FROM EmployeeSalary
    WHERE emp_status = 'Active'
    AND emp_salary > dept_avg
)

SELECT
    emp_id,
    emp_name,
    dept_id,
    emp_salary,
    ROUND(dept_avg, 2) AS `Department Average Salary`,
    ROUND(emp_salary - dept_avg, 2) AS `Salary Difference`
FROM ActiveEmployees
ORDER BY `Salary Difference` DESC;


-- HR wants to identify the highest-paid active employees in departments whose average salary is greater than ₹50,000.
-- Display:
-- - Employee ID
-- - Employee name
-- - Department ID
-- - Employee salary
-- - Department average salary
-- - Total active employees in the department
-- - Department-wise salary rank
-- Conditions:
-- - Consider only active employees for all calculations.
-- - Consider only departments whose average salary is greater than ₹50,000.
-- - Display employees receiving the highest salary within each qualifying department.
-- - If multiple employees share the highest salary, display all of them.
-- - Round the department average salary to two decimal places.
-- - Sort by department average salary in descending order, followed by employee name in ascending order.
-- - Use at least two CTEs.
-- - Do not manually enter department IDs or salary values.

WITH TOTALCOUNT AS (
    SELECT *,
        COUNT(*) OVER (PARTITION BY dept_id) AS total,
        AVG(emp_salary) OVER (PARTITION BY dept_id)
            AS `Department Average Salary`
    FROM Employee
    WHERE emp_status = 'Active'
),

DepartmentSalary AS (
    SELECT *,
        DENSE_RANK() OVER (
            PARTITION BY dept_id
            ORDER BY emp_salary DESC
        ) AS `Salary Rank`
    FROM TOTALCOUNT
    WHERE `Department Average Salary` > 50000
)

SELECT
    emp_id,
    emp_name,
    dept_id,
    emp_salary,
    ROUND(`Department Average Salary`, 2) AS `Department Average Salary`,
    total AS `Total Employee`,
    `Salary Rank`
FROM DepartmentSalary
WHERE `Salary Rank` = 1
ORDER BY `Department Average Salary` DESC, emp_name ASC;


-- HR wants to identify departments where the total monthly payroll of active employees exceeds ₹60,000 and generate a salary comparison report for those employees.
-- Display:
-- - Employee ID
-- - Employee name
-- - Department ID
-- - Employee salary
-- - Total active employees in the department
-- - Department's total monthly payroll
-- - Department's average salary
-- - Difference between employee salary and department average salary
-- - Department-wise salary rank
-- Conditions:
-- - Consider only active employees for all calculations.
-- - Include only departments whose total monthly payroll exceeds ₹60,000.
-- - Display employees whose salary is greater than or equal to their department's average salary.
-- - Employees with identical salaries should receive the same rank, without skipping rank numbers.
-- - Round average salaries and salary differences to two decimal places.
-- - Sort by department payroll descending, followed by salary rank ascending and employee name ascending.
-- - Use at least two CTEs.

WITH ActiveEmployee AS (SELECT *, COUNT(*) OVER(PARTITION BY dept_id) AS `Active Employee` FROM Employee WHERE emp_status = 'Active'),

DepartmentSalary AS (SELECT *, SUM(emp_salary) OVER(PARTITION BY dept_id) AS `Total Monthly Payroll`, AVG(emp_salary) OVER(PARTITION BY dept_id) AS `Department Average Salary`, DENSE_RANK() OVER(PARTITION BY dept_id ORDER BY emp_salary DESC) AS salary_rank FROM ActiveEmployee),

Employees AS (SELECT * FROM DepartmentSalary WHERE emp_salary >= `Department Average Salary` AND `Total Monthly Payroll` > 60000)

SELECT emp_id, emp_name, dept_id, emp_salary, `Active Employee` AS `Total Employees`, `Total Monthly Payroll` AS `Total Monthly Payroll`, ROUND(`Department Average Salary`, 2) AS `Department Average Salary`, ROUND(emp_salary - `Department Average Salary`, 2) AS `Salary Difference`, salary_rank AS `Salary Rank` FROM Employees ORDER BY `Total Monthly Payroll` DESC, salary_rank ASC, emp_name ASC;

-- HR wants to generate all dates from 2026-12-21 to 2026-12-31, including both dates.

WITH RECURSIVE DateGenerate AS (

    SELECT DATE('2026-12-21') AS report_date

    UNION ALL

    SELECT DATE_ADD(report_date, INTERVAL 1 DAY)
    FROM DateGenerate
    WHERE report_date < '2026-12-31'
)

SELECT * FROM DateGenerate
ORDER BY report_date;

-- HR wants to display the number of employees who joined each day, starting from the earliest employee joining date until today.

