-- HR wants to generate a report of employees who recently joined the company.
-- Display the following columns:
-- - Employee ID
-- - Employee name
-- - Employee salary
-- - Joining date in DD-MM-YYYY format
-- - Joining year
-- - Joining month name
-- - Total number of days completed since joining
-- - Probation completion date (6 months after joining)
-- - Total completed months in the company
-- Conditions
-- - Consider only active employees.
-- - Employees must have joined within the last 30 days, including today.
-- - Salary must be greater than ₹50,000.
-- - Sort by joining date in descending order, followed by salary in descending order.
-- - Do not manually enter the current date.
-- - Perform everything in a single query using our Employee table.

SELECT
    emp_id,
    emp_name,
    emp_salary,

    DATE_FORMAT(emp_join_date, '%d-%m-%Y')
        AS `Joining Date`,

    YEAR(emp_join_date)
        AS `Joining Year`,

    MONTHNAME(emp_join_date)
        AS `Joining Month`,

    DATEDIFF(CURDATE(), emp_join_date)
        AS `Completed Days`,

    DATE_ADD(emp_join_date, INTERVAL 6 MONTH)
        AS `Probation Completion Date`,

    TIMESTAMPDIFF(MONTH, emp_join_date, CURDATE())
        AS `Completed Months`

FROM Employee
WHERE emp_status = 'Active'
    AND emp_salary > 50000
    AND emp_join_date BETWEEN DATE_SUB(CURDATE(), INTERVAL 30 DAY)
                          AND CURDATE()

ORDER BY emp_join_date DESC, emp_salary DESC;


Display the following columns:
- Joining year
- Joining month number
- Joining month name
- Last date of the joining month
- Total employees recruited
- Total active employees recruited
- Total inactive employees recruited
- Average monthly salary (rounded to two decimal places)
- Earliest joining date in that month
- Latest joining date in that month
Conditions
- Consider only employees who joined in the current year.
- Include only employees earning between ₹30,000 and ₹1,20,000.
- Display only months where at least two employees joined.
- Sort chronologically by joining month.
- Do not manually enter the current year.
- Perform everything in a single query using our Employee table.
This question combines date functions with your previously learned SQL concepts.

SELECT
    YEAR(emp_join_date) AS `Joining Year`,
    MONTH(emp_join_date) AS `Joining Month`,
    MONTHNAME(emp_join_date) AS `Month Name`,
    LAST_DAY(emp_join_date) AS `Last Date`,
    COUNT(*) AS `Total Employees`,
    COUNT(CASE WHEN emp_status = 'Active' THEN 1 END)
        AS `Active Employees`,
    COUNT(CASE WHEN emp_status = 'Inactive' THEN 1 END)
        AS `Inactive Employees`,
    ROUND(AVG(emp_salary), 2) AS `Average Salary`,
    MIN(emp_join_date) AS `Earliest`,
    MAX(emp_join_date) AS `Latest`
FROM Employee
WHERE YEAR(emp_join_date) = YEAR(CURDATE())
    AND emp_salary BETWEEN 30000 AND 120000
GROUP BY
    YEAR(emp_join_date),
    MONTH(emp_join_date),
    MONTHNAME(emp_join_date),
    LAST_DAY(emp_join_date)
HAVING COUNT(*) >= 2
ORDER BY MONTH(emp_join_date) ASC;

SELECT emp_name, emp_salary, AVG(emp_salary) OVER ()
FROM Employee;  

SELECT
    emp_name,
    emp_salary,
    AVG(emp_salary) OVER (),
    MAX(emp_salary) OVER (),
    MIN(emp_salary) OVER (),
    COUNT(*) OVER (),
    SUM(emp_salary) OVER ()
FROM Employee;

SELECT
    emp_name,
    dept_id,
    emp_salary,
    AVG(emp_salary) OVER (PARTITION BY dept_id) AS `Average Salary`
FROM Employee;


-- Display:
-- - Employee ID
-- - Employee name
-- - Department ID
-- - Employee salary
-- - Department's average salary
-- - Department's highest salary
-- - Total active employees in that department
-- - Difference between the employee's salary and their department's average salary
-- - Overall average salary of all active employees
-- Conditions:
-- - Consider only active employees for all calculations.
-- - Preserve every individual employee record.
-- - Round average salaries and salary differences to two decimal places.
-- - Sort by department ID in ascending order, followed by salary in descending order.
-- - Do not use GROUP BY or subqueries.

SELECT
    emp_id AS `Employee ID`,
    emp_name AS `Employee Name`,
    dept_id AS `Department ID`,
    emp_salary AS `Employee Salary`,

    ROUND(AVG(emp_salary) OVER (PARTITION BY dept_id), 2)
        AS `Department Average Salary`,

    MAX(emp_salary) OVER (PARTITION BY dept_id)
        AS `Highest Salary`,

    ROUND(emp_salary - AVG(emp_salary) OVER (PARTITION BY dept_id), 2)
        AS `Salary Difference`,

    COUNT(*) OVER (PARTITION BY dept_id)
        AS `Total Active Employees`,

    ROUND(AVG(emp_salary) OVER (), 2)
        AS `Average Salary`

FROM Employee
WHERE emp_status = 'Active'
ORDER BY dept_id ASC, emp_salary DESC;


SELECT
    emp_name,
    emp_salary,
    ROW_NUMBER() OVER (ORDER BY emp_salary DESC) AS Sr_No
FROM Employee;

HR wants to assign a separate serial number to every employee within their respective department, based on salary from highest to lowest.

Display:
- Employee ID
- Employee name
- Department ID
- Employee salary
- Department-wise row number
Numbering must restart from 1 for each department.


SELECT emp_id, emp_name, dept_id, emp_salary, ROW_NUMBER() OVER(PARTITION BY dept_id  ORDER BY emp_salary DESC, emp_id ASC) AS `Department wise SR_no.` FROM Employee;

SELECT
    emp_name,
    emp_salary,
    RANK() OVER (ORDER BY emp_salary DESC) AS `Salary Rank`
FROM Employee;

SELECT
    emp_name,
    emp_salary,
    DENSE_RANK() OVER (ORDER BY emp_salary DESC) AS `Salary Rank`
FROM Employee;

SELECT
    emp_name,
    emp_salary,
    LAG(emp_salary) OVER (ORDER BY emp_salary ASC)
        AS `Previous Salary`
FROM Employee;

Display:
- Employee ID
- Employee name
- Employee salary
- Previous employee's salary
- Difference between current and previous employee's salary
Conditions:
- Consider only active employees.
- Arrange employees by salary from lowest to highest.
- If salaries are identical, use employee ID in ascending order.
- If there is no previous employee, display NULL for the previous salary and salary difference.
- Do not use a self join or subquery.


SELECT
    emp_id,
    emp_name,
    emp_salary,
    LAG(emp_salary) OVER (ORDER BY emp_salary ASC, emp_id ASC)
        AS `Previous Salary`,

    emp_salary - LAG(emp_salary) OVER (ORDER BY emp_salary ASC, emp_id ASC)
        AS `Salary Difference`

FROM Employee
WHERE emp_status = 'Active'
ORDER BY emp_salary ASC, emp_id ASC;

-- Suppose HR wants to compare each employee's salary with the next employee's salary.

SELECT
    emp_name,
    emp_salary,
    LEAD(emp_salary) OVER (ORDER BY emp_salary ASC, emp_id ASC)
        AS `Next Salary`
FROM Employee;

-- HR wants to generate a department-wise salary comparison report.
-- Display:
-- - Employee ID
-- - Employee name
-- - Department ID
-- - Current salary
-- - Previous employee's salary within the same department
-- - Next employee's salary within the same department
-- - Difference between current salary and previous salary
-- - Difference between next salary and current salary
-- Conditions
-- - Consider all employees.
-- - Compare employees only within their respective departments.
-- - Arrange salaries from lowest to highest within each department.
-- - If salaries are identical, use employee ID in ascending order.
-- - Display NULL when there is no previous or next employee.
-- - Sort the final result by department ID, salary and employee ID in ascending order.
-- - Do not use subqueries or joins.

SELECT
    emp_id,
    emp_name,
    dept_id,
    emp_salary,

    LAG(emp_salary) OVER (
        PARTITION BY dept_id
        ORDER BY emp_salary ASC, emp_id ASC
    ) AS `Previous Salary`,

    LEAD(emp_salary) OVER (
        PARTITION BY dept_id
        ORDER BY emp_salary ASC, emp_id ASC
    ) AS `Next Salary`,

    emp_salary - LAG(emp_salary) OVER (
        PARTITION BY dept_id
        ORDER BY emp_salary ASC, emp_id ASC
    ) AS `Previous Salary Difference`,

    LEAD(emp_salary) OVER (
        PARTITION BY dept_id
        ORDER BY emp_salary ASC, emp_id ASC
    ) - emp_salary AS `Next Salary Difference`

FROM Employee
ORDER BY dept_id ASC, emp_salary ASC, emp_id ASC;

-- Har row mein previous total ke saath current salary add hoti jayegi.

SELECT
    emp_name,
    emp_salary,
    SUM(emp_salary) OVER (ORDER BY emp_id) AS `Running Total`
FROM Employee
ORDER BY emp_id;

-- Display:
-- - Employee ID
-- - Employee name
-- - Department ID
-- - Employee salary
-- - Department-wise running total salary
-- - Total monthly salary of the entire department
-- Conditions
-- - Include all employees.
-- - Calculate the running total in ascending order of employee ID within each department.
-- - Restart the running total whenever the department changes.
-- - Preserve every individual employee record.
-- - Sort the final result by department ID and employee ID in ascending order.
-- - Do not use GROUP BY, subqueries or joins.
-- Write the query yourself using our Employee table.


SELECT emp_id, emp_name, dept_id, emp_salary, SUM(emp_salary) OVER(PARTITION BY dept_id ORDER BY emp_id ASC) AS `Department Wise Total`, SUM(emp_salary) OVER (PARTITION BY dept_id)
AS `Total Monthly Salary` FROM Employee ORDER BY dept_id ASC, emp_id ASC;

SELECT
    emp_name,
    dept_id,
    emp_salary,
    ROW_NUMBER() OVER (
        PARTITION BY dept_id
        ORDER BY emp_salary DESC, emp_id ASC
    ) AS rn
FROM Employee;

-- HR wants to identify employees receiving the two highest distinct salaries within each department for a performance review.
-- Display:
-- - Employee ID
-- - Employee name
-- - Department ID
-- - Employee salary
-- - Department-wise salary rank
-- Conditions
-- - Consider only active employees.
-- - Consider only employees with at least 2 years of experience.
-- - Display employees receiving the highest or second-highest distinct salary within their department.
-- - If multiple employees receive the same qualifying salary, display all of them.
-- - If a department has only one distinct salary, display its eligible employees.
-- - Sort by department ID ascending, salary rank ascending and employee name ascending.
-- - Do not manually enter salary values.
-- - Perform everything in a single query using our Employee table.

SELECT *
FROM (
    SELECT
        emp_id,
        emp_name,
        dept_id,
        emp_salary,
        DENSE_RANK() OVER (
            PARTITION BY dept_id
            ORDER BY emp_salary DESC
        ) AS salary_rank

    FROM Employee
    WHERE emp_status = 'Active'
        AND emp_experience >= 2

) AS ranked_employees
WHERE salary_rank <= 2
ORDER BY dept_id ASC, salary_rank ASC, emp_name ASC;