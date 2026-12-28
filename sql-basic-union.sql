-- HR wants a combined list of department IDs from:
-- - Departments containing active employees earning more than ₹50,000.
-- - Departments having active projects with a budget greater than ₹2,00,000.
-- Requirements:
-- - Display Department ID.
-- - Department IDs must not be repeated.
-- - Sort by department ID in ascending order.

SELECT dept_id FROM Employee WHERE emp_status = 'Active' AND emp_salary > 50000
UNION
SELECT dept_id FROM Projects WHERE project_status = 'Active' AND project_budget > 200000
ORDER BY dept_id ASC;

-- HR wants a combined report of employee expenses and project budgets.

-- Display three columns:
-- - Name
-- - Amount
-- - Category
-- Conditions:
-- - For active employees, display employee name, monthly salary and category 'Employee Salary'.
-- - For active projects, display project name, project budget and category 'Project Budget'.
-- - Preserve all records, including duplicates.
-- - Sort by amount in descending order.

SELECT emp_name AS Name,
       emp_salary AS Amount,
       'Employee Salary' AS Category
FROM Employee
WHERE emp_status = 'Active'

UNION ALL

SELECT project_name,
       project_budget,
       'Project Budget'
FROM Projects
WHERE project_status = 'Active'

ORDER BY Amount DESC;

OUTPUT 
+----------------------+-----------+-----------------+
| Name                 | Amount    | Category        |
+----------------------+-----------+-----------------+
| HR Management System | 500000.00 | Project Budget  |
| Analytics Dashboard  | 450000.00 | Project Budget  |
| Payroll System       | 350000.00 | Project Budget  |
| Employee Training    | 150000.00 | Project Budget  |
| Arjun                | 104362.50 | Employee Salary |
| Amit                 | 104362.50 | Employee Salary |
| Rahul                |  63525.00 | Employee Salary |
+----------------------+-----------+-----------------+


HR wants a combined report of employees requiring performance reviews and projects requiring budget reviews.

Display:
- Record ID
- Name
- Amount
- Review Type
Conditions:
- Active employees with at least 3 years of experience should appear with their salary and review type 'Performance Review'.
- Active projects with a budget greater than ₹3,00,000 should appear with their budget and review type 'Budget Review'.
- Preserve all records, including duplicates.
- Sort by amount in descending order.


SELECT emp_id AS `Record ID`,
       emp_name AS Name,
       emp_salary AS Amount,
       'Performance Review' AS `Review Type`
FROM Employee
WHERE emp_status = 'Active' AND emp_experience >= 3

UNION ALL

SELECT project_id,
       project_name,
       project_budget,
       'Budget Review'
FROM Projects
WHERE project_status = 'Active' AND project_budget > 300000

ORDER BY Amount DESC;


SELECT emp_name AS Name, 'Active Employee' AS Category
FROM Employee
WHERE emp_status = 'Active'

UNION ALL

SELECT emp_name, 'Inactive Employee'
FROM Employee
WHERE emp_status = 'Inactive'

UNION ALL

SELECT project_name, 'Active Project'
FROM Projects
WHERE project_status = 'Active';

---------------------------------------
SELECT e.emp_id, e.emp_name, d.dept_id
FROM Employee e
LEFT JOIN Departments d
ON e.dept_id = d.dept_id

UNION ALL

SELECT e.emp_id, e.emp_name, d.dept_id
FROM Departments d
LEFT JOIN Employee e
ON d.dept_id = e.dept_id
WHERE e.emp_id IS NULL;