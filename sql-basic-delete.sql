-- Delte a row for that delte if need to delte whole column then alter drop

DELETE FROM Employees WHERE emp_id = 2;

-- Delte multiple row the in is connkind of work ads OR
DELETE FROM Employees
WHERE emp_id IN (1, 3, 5);

-- With multiple condition
DELETE FROM Employees WHERE emp_status = "Inactice' AND emp_exp <1;

-- Null Balue Checking here
DELETE FROM Employees
WHERE emp_status = 'Inactive'
AND emp_age IS NULL;

-- delte with multi condition
DELETE FROM Employees
WHERE emp_status IN ('Inactive', 'Resigned')
AND emp_experience < 2
AND emp_salary BETWEEN 15000 AND 30000;

-- Delete bewtween another look
DELETE FROM Employees
WHERE emp_status IN ('Inactive', 'Resigned')
AND emp_experience < 2
AND emp_salary >= 15000
AND emp_salary <= 30000;