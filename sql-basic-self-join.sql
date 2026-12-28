-- HR wants to find all employees who have more experience than Priya.

-- Display:
-- - Employee ID
-- - Employee name
-- - Employee experience
-- - Employee salary
-- Conditions:
-- - Consider only active employees.
-- - Do not manually enter Priya's experience.
-- - Sort by experience in descending order.

SELECT e1.emp_id AS `Employee ID`, e1.emp_name AS `Employee Name`, e1.emp_experience AS `Employee Experience`, e1.emp_salary AS `Employee Salary` FROM Employee e1 INNER JOIN Employee e2 ON e1.emp_experience > e2.emp_experience WHERE e2.emp_name = 'Priya' AND e1.emp_status ='Active' ORDER BY e1.emp_experience DESC;

-- In a real world project this happened
SELECT e1.emp_id, e1.emp_name, e1.emp_experience
FROM Employee e1
INNER JOIN Employee e2
ON e1.emp_experience > e2.emp_experience
WHERE e2.emp_id = 2
AND e1.emp_status = 'Active';

-- HR wants to identify employees who earn more than another employee working in the same department.

-- Display:
-- - Department ID
-- - Employee name
-- - Employee salary
-- - Colleague name
-- - Colleague salary
-- - Salary difference
-- Conditions:
-- - Do not manually enter any employee's name, department or salary.
-- - Sort by salary difference in descending order.

SELECT e1.dept_id AS  `Department ID`, e1.emp_name AS `Employee Name`, e1.emp_salary AS `Employee Salary`, e2.emp_name AS `Colleague Name`, e2.emp_salary AS `Colleague Salary`, e1.emp_salary - e2.emp_salary AS `Salary Difference` FROM Employee e1 INNER JOIN Employee e2 ON e1.dept_id = e2.dept_id AND e1.emp_salary > e2.emp_salary
ORDER BY `Salary Difference` DESC;


-- HR wants to identify pairs of different employees who work in the same department and receive the same salary.

-- Display:
-- - Department ID
-- - First employee name
-- - Second employee name
-- - Salary
-- - Experience difference (non-negative)
-- Conditions:
-- - Both employees must be active.
-- - An employee should not be compared with themselves.
-- - Do not display duplicate pairs (e.g., Amit–Arjun and Arjun–Amit).
-- - Sort by salary in descending order.

SELECT e1.dept_id AS `Department ID` , e1.emp_name AS `First Employee Name`, e2.emp_name AS `Second Employee Name`, e1.emp_salary AS `Salary`, e1.emp_salary - e2.emp_salary AS `Salary Difference` FROM Employee e1 INNER JOIN Employee e2 ON e1.dept_id = e2.dept_id AND e1.emp_salary = e2.emp_salary WHERE e1.emp_status = 'Active'
AND e2.emp_status = 'Active'
ORDER BY e1.emp_salary DESC;

SELECT e1.dept_id AS `Department ID`,
       e1.emp_name AS `First Employee Name`,
       e2.emp_name AS `Second Employee Name`,
       e1.emp_salary AS `Salary`,
       ABS(e1.emp_experience - e2.emp_experience) AS `Experience Difference`
FROM Employee e1
INNER JOIN Employee e2
ON e1.dept_id = e2.dept_id
AND e1.emp_salary = e2.emp_salary
AND e1.emp_id < e2.emp_id
WHERE e1.emp_status = 'Active'
AND e2.emp_status = 'Active'
ORDER BY e1.emp_salary DESC;

-- HR wants a report showing all active employees and their assigned projects that have an Active project status.

-- Display:
-- - Employee ID
-- - Employee name
-- - Project name
-- - Project budget
-- Conditions:
-- - Active employees who have no active projects must also appear.
-- - Project name and budget should display NULL when no active project matches.
-- - Sort by employee name in ascending order.

SELECT e.emp_id, e.emp_name, p.project_name, p.project_budget
FROM Employee e
LEFT JOIN (
    EmployeeProjects ep
    INNER JOIN Projects p
    ON ep.project_id = p.project_id
    AND p.project_status = 'Active'
)
ON e.emp_id = ep.emp_id
WHERE e.emp_status = 'Active'
ORDER BY e.emp_name ASC;