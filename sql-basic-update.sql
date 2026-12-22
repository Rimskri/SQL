--UPDAte us starting

UPDATE Employees SET emp_age = 24 WHERE emp_id = 1;

-- Multiple col Value simultaneously 
UPDATE Employees SET emp_age = 30, emp_BOB = '2000-12-12' WHERE emp_id = 2;

-- multiple recorda value change
UPDATE Employees SET emp_status = 'Inactive' WHERE (emp_id IN(2,4,6));

UPDATE Employees SET emp_salary = emp_salary + (emp_salary * 0.10) WHERE emp_experience>=3 AND emp_status = 'Active';

UPDATE Employees SET emp_age = 25 WHERE emp_age IS NULL;

-- When you want to different value for a particular thing in differnet  multiple rows
UPDATE Employees
SET emp_age = CASE
    WHEN emp_id = 1 THEN 24
    WHEN emp_id = 2 THEN 28
    WHEN emp_id = 3 THEN 32
    WHEN emp_id = 4 THEN 38
    WHEN emp_id = 5 THEN 42
    WHEN emp_id = 6 THEN 50
    ELSE emp_age
END;

-- Multiple condition simultaneously
UPDATE Employees
SET emp_salary = CASE
    WHEN emp_experience >= 5 THEN emp_salary * 1.20
    WHEN emp_experience >= 2 THEN emp_salary * 1.10
    WHEN emp_experience < 2 THEN emp_salary * 1.05
    ELSE emp_salary
END
WHERE emp_status = 'Active';

-- Another example of simultaneously
UPDATE Employees SET emp_salary = CASE
WHEN (emp_experience >=5 AND emp_age>=30) THEN emp_salary * 1.25
WHEN emp_experience >= 3 THEN emp_salary * 1.15
WHEN emp_experience >= 1 THEN emp_salary * 1.05
ELSE emp_salary
END 
WHERE emp_status = "Active";

