-- HR wants to generate a report showing all employees and their assigned projects, including employees who haven't been assigned any project.
-- Display:
-- - Employee ID
-- - Employee name
-- - Project ID
-- - Project role
-- Sort the results by employee name in ascending order.

SELECT e.emp_id, e.emp_name, p.project_id, p.project_role
FROM Employee e
LEFT JOIN EmployeeProjects p
ON e.emp_id = p.emp_id
ORDER BY e.emp_name ASC;

-- HR wants to identify employees who have not been assigned any project.

-- Display:
-- - Employee ID
-- - Employee name
-- - Employee salary
-- - Employee status
-- Consider only active employees and sort them by salary in descending order.

SELECT e.emp_id, e.emp_name, e.emp_salary, e.emp_status
FROM Employee e
LEFT JOIN EmployeeProjects ep
ON e.emp_id = ep.emp_id
WHERE e.emp_status = 'Active'
AND ep.emp_id IS NULL
ORDER BY e.emp_salary DESC;

-- HR wants to identify all projects that have not been assigned to any employee.

-- Display:
-- - Project ID
-- - Project name
-- - Project budget
-- - Project status
-- Conditions:
-- - Project status must be Active.
-- - Project budget must be greater than ₹2,00,000.
-- - Sort by project budget in descending order.

SELECT p.project_id, p.project_name, p.project_status, p.project_budget FROM Projects p LEFT JOIN EmployeeProjects ep ON p.project_id = ep.project_id WHERE p.project_status = 'Active' AND p.project_budget > 200000 AND ep.emp_id IS NULL ORDER BY p.project_budget DESC;

-- HR wants a report showing every employee and their total number of assigned projects, including employees with zero projects.

-- Display:
-- - Employee ID
-- - Employee name
-- - Employee salary
-- - Total assigned projects
-- Conditions:
-- - Consider only active employees.
-- - Salary must be greater than ₹50,000.
-- - Sort by total assigned projects in descending order.
-- - If project counts are equal, sort by salary in descending order.

SELECT e.emp_id, e.emp_name, e.emp_salary, COUNT(ep.project_id) AS `Total Assigned Project` FROM Employee e LEFT JOIN EmployeeProjects ep ON e.emp_id = ep.emp_id WHERE e.emp_status = 'Active' AND e.emp_salary > 50000 GROUP BY e.emp_id ORDER BY `Total Assigned Project` DESC, e.emp_salary DESC;

-- HR wants a department-wise report, including departments that have no employees.

-- Display:
-- - Department ID
-- - Department name
-- - Total number of employees
-- - Total number of active employees
-- - Total monthly salary (show 0 instead of NULL)
-- Sort by total number of employees in descending order.

SELECT d.dept_id, d.dept_name, COUNT(e.emp_id), COUNT(CASE WHEN e.emp_status = 'Active' THEN 1 END) AS `Total Active Employee`, IFNULL(SUM(e.emp_salary), 0) AS `Total Monthy Salary` FROM Departments d LEFT JOIN Employee e ON d.dept_id = e.dept_id 
GROUP BY d.dept_id ORDER BY COUNT(e.emp_id) DESC; 


-- HR wants an employee-wise attendance report, including employees who have no attendance records.

-- Display:
-- - Employee ID
-- - Employee name
-- - Total attendance records
-- - Total present days
-- - Total absent days
-- - Total leave days
-- Conditions:
-- - Consider only active employees.
-- - Employees without attendance records should display 0 for all counts.
-- - Sort by total present days in descending order.
-- - If present days are equal, sort by employee name in ascending order.

SELECT e.emp_id, e.emp_name, COUNT(a.attendance_id) AS `Total Attendance Day`, COUNT(CASE WHEN a.attendance_status = 'Present' THEN 1 END) AS `Total Present Days`, COUNT(CASE WHEN a.attendance_status = 'Absent' THEN 1 END) AS `Total Absent Days`, COUNT(CASE WHEN a.attendance_status = 'Leave' THEN 1 END) AS `Total Leave Days` FROM Employee e LEFT JOIN Attendance a ON e.emp_id = a.emp_id WHERE e.emp_status = 'Active' GROUP BY e.emp_id ORDER BY `Total Present Days` DESC, e.emp_name ASC;