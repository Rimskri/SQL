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

