START TRANSACTION;

SAVEPOINT before_salary_update;

UPDATE Employee
SET emp_salary = emp_salary + 5000
WHERE dept_id = 2;

-- Verify updated salaries
SELECT emp_id, emp_name, emp_salary
FROM Employee
WHERE dept_id = 2;

-- HR notices employee ID 15 should not be updated

ROLLBACK TO SAVEPOINT before_salary_update;

-- Run the corrected update
UPDATE Employee
SET emp_salary = emp_salary + 5000
WHERE dept_id = 2
AND emp_id <> 15;

-- Verify again
SELECT emp_id, emp_name, emp_salary
FROM Employee
WHERE dept_id = 2;

COMMIT;



START TRANSACTION;

UPDATE Employee
SET emp_salary = emp_salary + 5000
WHERE emp_id = 1;

SAVEPOINT step1;

UPDATE Employee
SET emp_salary = emp_salary + 3000
WHERE emp_id = 2;

RELEASE SAVEPOINT step1;

COMMIT;