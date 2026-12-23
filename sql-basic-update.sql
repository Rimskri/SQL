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

UPDATE Employees
SET
    emp_salary = CASE
        WHEN emp_id = 1 THEN 50000
        ELSE emp_salary
    END,

    emp_age = CASE
        WHEN emp_id = 1 THEN 25
        WHEN emp_id = 3 THEN 32
        ELSE emp_age
    END,

    emp_name = CASE
        WHEN emp_id = 2 THEN 'Rahul'
        ELSE emp_name
    END,

    emp_experience = CASE
        WHEN emp_id = 2 THEN 5
        ELSE emp_experience
    END,

    emp_status = CASE
        WHEN emp_id = 3 THEN 'Inactive'
        ELSE emp_status
    END

WHERE emp_id IN (1, 2, 3);


UPDATE Employees
SET emp_salary = 50000, emp_age = 25
WHERE emp_id = 1;

UPDATE Employees
SET emp_name = 'Rahul', emp_experience = 5
WHERE emp_id = 2;

UPDATE Employees
SET emp_age = 32, emp_status = 'Inactive'
WHERE emp_id = 3;

UPDATE Employees
SET dept_id = 3
WHERE dept_id = 1;