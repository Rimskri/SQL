-- HR wants to display the following information:
-- - Employee ID.
-- - Employee name.
-- - Attendance date.
-- - Attendance status.
-- Display only employees whose attendance status is Absent.

-- Sort the results by attendance date in descending order.

SELECT e.emp_id, e.emp_name, a.attendance_date, a.attendance_status FROM Employee e INNER JOIN Attendance a ON e.emp_id = a.emp_id WHERE a.attendance_status = 'absent' ORDER BY a.attendance_date DESC;

-- Management wants to display:
-- - Project name.
-- - Project budget.
-- - Project status.
-- - Assigned employee ID.
-- - Employee's project role.
-- Conditions:
-- - Project must be Active.
-- - Project budget must be between ₹1,50,000 and ₹5,00,000.
-- - Exclude employees whose project role is Coordinator.
-- Sort by project budget in descending order.


SELECT p.project_name, p.project_budget, p.project_status, e.emp_id, e.project_role FROM Projects p INNER JOIN Employeeprojects e ON p.project_id = e.project_id
WHERE p.project_status = 'Active' AND p.project_budget BETWEEN 150000 AND 500000 AND e.project_role <> 'Coordinator' ORDER BY p.project_budget DESC;


-- HR wants to identify employees with good attendance.

-- Display:
-- - Employee ID.
-- - Employee name.
-- - Monthly salary.
-- - Total number of Present days.
-- Conditions:
-- - Employee must be Active.
-- - Monthly salary must exceed ₹50,000.
-- - Employee must have at least two Present days.
-- Sort by total Present days in descending order.

SELECT e.emp_id, e.emp_name, e.emp_salary,
       COUNT(CASE WHEN a.attendance_status = 'Present' THEN 1 END)
       AS `Total Present Days`
FROM Employee e
INNER JOIN Attendance a
ON e.emp_id = a.emp_id
WHERE e.emp_status = 'Active'
    AND e.emp_salary > 50000
GROUP BY e.emp_id, e.emp_name, e.emp_salary
HAVING `Total Present Days` >= 2
ORDER BY `Total Present Days` DESC;

-- Management wants to identify projects that have at least two employees assigned.

-- Display:
-- - Project ID.
-- - Project name.
-- - Project budget.
-- - Total assigned employees.
-- Conditions:
-- - Project budget must be between ₹1,00,000 and ₹5,00,000.
-- - Project must not be Cancelled.
-- - At least two employees must be assigned to each project.
-- Sort by total assigned employees in descending order, followed by project budget in descending order.


SELECT p.project_id AS `Project ID`, p.project_name AS `Project Name`, p.project_budget AS `Project Budget`, COUNT(e.emp_id) AS `Total Assigned Employees` FROM Projects p INNER JOIN EmployeeProjects e ON p.project_id = e.project_id WHERE p.project_budget BETWEEN 100000 AND 500000 AND p.project_status <> 'Cancelled' GROUP BY p.project_id HAVING `Total Assigned Employees` >=2 ORDER BY `Total Assigned Employees` DESC, `Project Budget` DESC; 


-- Management wants to display:
-- - Employee name.
-- - Employee salary.
-- - Project name.
-- - Project budget.
-- - Project role.
-- Include only Active employees working on Active projects with a project budget greater than ₹2,00,000.

-- Sort by project budget in descending order.

SELECT e.emp_name, e.emp_salary,
       p.project_name, p.project_budget, ep.project_role
FROM Employee e
INNER JOIN EmployeeProjects ep
ON e.emp_id = ep.emp_id
INNER JOIN Projects p
ON ep.project_id = p.project_id
WHERE e.emp_status = 'Active'
    AND p.project_status = 'Active'
    AND p.project_budget > 200000
ORDER BY p.project_budget DESC;