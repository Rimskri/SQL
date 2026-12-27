-- ### **HAVING**

-- `HAVING` is used to filter groups after `GROUP BY`. It can apply conditions to aggregate results and grouped columns, whereas `WHERE` filters individual records before grouping.

-- **Example:** Suppose HR wants to find departments whose combined monthly salary is greater than ₹1,00,000. We first calculate the total salary of each department using `SUM()` and `GROUP BY`, then use `HAVING` to filter departments whose total salary exceeds ₹1,00,000.

-- ```sql
-- SELECT dept_id AS `Department ID`,
--        SUM(emp_salary) AS `Combined Salary`
-- FROM Employee
-- GROUP BY dept_id
-- HAVING `Combined Salary` > 100000;
-- ```

-- **Note:** We cannot use `WHERE` here because the combined salary is calculated after grouping.


-- HR wants to find departments whose **average monthly salary is greater than ₹50,000**.

-- Display:

-- - Department ID.
-- - Total number of employees.
-- - Average monthly salary rounded to two decimal places.

-- Sort the results by average salary from highest to lowest.

-- Write a single SQL query using your `Employee` table.

SELECT dept_id AS  `Department ID`, COUNT(*) AS `Total Employees`, ROUND(avg(emp_salary),2) AS `Average Salary` FROM Employee GROUP BY `Department ID` HAVING `Average Salary` > 50000 ORDER BY `Average Salary` DESC; 

-- HAVING — Task 2
-- HR wants a department-wise report considering only Active employees.

-- Include departments that satisfy both conditions:
-- - Have at least 2 Active employees.
-- - Have a combined monthly salary greater than ₹1,50,000.
-- Display:
-- - Department ID.
-- - Total Active employees.
-- - Total monthly salary.
-- - Average monthly salary.
-- Sort by total monthly salary in descending order.

SELECT dept_id AS `Department ID`, COUNT(*) AS `Total Employees`, SUM(emp_salary) AS `Total Salary Monthly`, ROUND(AVG(emp_salary),2) AS `Average Salary` FROM Employee WHERE emp_status = 'Active' GROUP BY `Department ID` HAVING `Total Employees` >=2 AND `Total Salary Monthly` > 150000 ORDER BY `Total Salary Monthly` DESC;

-- HR wants to identify departments meeting the following conditions:
-- - Consider only employees earning between ₹40,000 and ₹1,20,000.
-- - Each department must have at least one Active employee.
-- - Each department must have at least one Inactive employee.
-- Display:
-- - Department ID.
-- - Total employees.
-- - Total Active employees.
-- - Total Inactive employees.
-- - Average monthly salary.

SELECT
    dept_id AS `Department ID`,
    COUNT(*) AS `Total Employees`,
    COUNT(CASE WHEN emp_status = 'Active' THEN 1 END) AS `Total Active Employees`,
    COUNT(CASE WHEN emp_status = 'Inactive' THEN 1 END) AS `Total Inactive Employees`,
    SUM(emp_salary) AS `Total Salary Monthly`,
    ROUND(AVG(emp_salary), 2) AS `Average Salary`
FROM Employee
WHERE emp_salary BETWEEN 40000 AND 120000
GROUP BY `Department ID`
HAVING `Total Active Employees` >= 1
    AND `Total Inactive Employees` >= 1
ORDER BY `Total Salary Monthly` DESC;


-- No, we've covered all the essential `HAVING` concepts for now.

-- ## **Next topic: SQL Logical Execution Order**

-- Although we write SQL queries in this order:

-- ```sql
-- SELECT
-- FROM
-- WHERE
-- GROUP BY
-- HAVING
-- ORDER BY
-- LIMIT
-- OFFSET
-- ```

-- SQL logically processes them in a different order.

-- | Execution order | Clause         | Purpose                                   |
-- | --------------- | -------------- | ----------------------------------------- |
-- | 1               | FROM           | Identifies the table                      |
-- | 2               | WHERE          | Filters individual rows                   |
-- | 3               | GROUP BY       | Creates groups                            |
-- | 4               | HAVING         | Filters groups                            |
-- | 5               | SELECT         | Produces selected columns and expressions |
-- | 6               | DISTINCT       | Removes duplicate result rows             |
-- | 7               | ORDER BY       | Sorts results                             |
-- | 8               | LIMIT / OFFSET | Restricts the returned records            |

-- This explains why `WHERE` cannot directly access aggregate results or aliases created in `SELECT`.

-- **Note:** This is the logical processing order. The database optimizer may use a different physical execution plan for better performance.

-- This is an important interview question. After understanding it, we'll move to **JOINs**.