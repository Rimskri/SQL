-- instead of using two diffrent query and runn separalty use same one query and then 

-- HR wants to find active employees who earn more than the average salary of inactive employees.

-- Display:
-- - Employee ID
-- - Employee name
-- - Employee salary
-- - Employee experience
-- Conditions:
-- - Do not manually calculate or enter the average salary.
-- - Sort by employee salary in descending order.

SELECT emp_id, emp_name, emp_salary, emp_experience FROM Employee WHERE emp_status = 'Active' AND emp_salary > (SELECT AVG(emp_salary) FROM Employee WHERE emp_status = 'Inactive') ORDER BY emp_salary DESC;

HR wants to find active projects whose budgets are greater than the total monthly salary of all active employees.

Display:
- Project ID
- Project name
- Project budget
- Project status
Conditions:
- Do not manually calculate or enter the total salary.
- Sort by project budget in descending order.

SELECT project_id, project_name, project_budget,project_status FROM Projects WHERE project_status = 'Active' AND project_budget > (SELECT SUM(emp_salary) FROM Employee WHERE emp_status = 'Active') ORDER BY project_budget DESC; 

HR wants to find employees receiving the second-highest distinct salary among active employees.

Display:
- Employee ID
- Employee name
- Employee salary
- Department ID
Conditions:
- Consider only active employees.
- If multiple active employees receive the second-highest salary, display all of them.
- Do not manually enter the salary.
- Use a subquery.


SELECT emp_id, emp_name, emp_salary, dept_id FROM Employee WHERE emp_status = 'Active'
AND emp_salary = (SELECT DISTINCT emp_salary FROM Employee WHERE emp_status = 'Active' ORDER BY emp_salary DESC LIMIT 1 OFFSET 1);

