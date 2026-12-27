-- Using the Projects and EmployeeProjects tables, display:
-- - Project name.
-- - Project budget.
-- - Assigned employee ID.
-- - Employee's project role.
-- Only display projects that have employee assignments.

SELECT
    e.emp_id AS `Employee ID`,
    p.project_name AS `Project Name`,
    p.project_budget AS `Project Budget`,
    e.project_role AS `Project Role`
FROM EmployeeProjects e
INNER JOIN Projects p
ON e.project_id = p.project_id;

-- HR wants to generate an attendance report for Active employees.

-- Using the Employee and Attendance tables, display:
-- - Employee ID.
-- - Employee name.
-- - Department ID.
-- - Attendance date.
-- - Attendance status.
-- Conditions:
-- - Include only Active employees.
-- - Attendance date must be between 2026-12-22 and 2026-12-24.
-- - Include only employees whose attendance status is Present.
-- - Sort by employee name in ascending order, then attendance date in descending order.
-- Use table aliases and write a single SQL query.

SELECT
    e.emp_id AS `Employee ID`,
    e.emp_name AS `Employee Name`,
    e.dept_id AS `Department ID`,
    a.attendance_date AS `Attendance Date`,
    a.attendance_status AS `Attendance Status`
FROM Employee e
INNER JOIN Attendance a
ON e.emp_id = a.emp_id
WHERE e.emp_status = 'Active'
    AND a.attendance_date BETWEEN '2026-12-22' AND '2026-12-24'
    AND a.attendance_status = 'Present'
ORDER BY e.emp_name ASC, a.attendance_date DESC;


-- Management wants to identify employees who are working on more than one project.

-- Generate a report containing:
-- - Employee ID.
-- - Employee name.
-- - Monthly salary.
-- - Total number of assigned projects.
-- Include only employees who are Active, earn more than ₹50,000 per month and are assigned to at least two projects.

-- Sort the results by the number of assigned projects in descending order. If two employees have the same number of projects, sort by salary from highest to lowest.

SELECT
    e.emp_id AS `Employee ID`,
    e.emp_name AS `Employee Name`,
    e.emp_salary AS `Employee Salary`,
    COUNT(ep.project_id) AS `Total Project Number`
FROM Employee e
INNER JOIN EmployeeProjects ep
ON e.emp_id = ep.emp_id
WHERE e.emp_status = 'Active'
    AND e.emp_salary > 50000
GROUP BY e.emp_id, e.emp_name, e.emp_salary
HAVING COUNT(ep.project_id) >= 2
ORDER BY `Total Project Number` DESC, e.emp_salary DESC;

-- HR wants to identify experienced employees with good attendance.

-- Generate a report displaying:
-- - Employee ID.
-- - Employee name.
-- - Monthly salary.
-- - Years of experience.
-- - Total recorded attendance days.
-- - Total Present days.
-- - Total Absent days.
-- Conditions:
-- - Employee must be Active.
-- - Employee must have at least 2 years of experience.
-- - Monthly salary must be between ₹50,000 and ₹1,20,000.
-- - Employee must have at least 2 Present days.
-- - Employee must have no Absent days.
-- Sort the results by total Present days in descending order, followed by monthly salary in descending order.





