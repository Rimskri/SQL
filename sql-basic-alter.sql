-- USing ALter in m ultipurpose

ALTER TABLE Employee
ADD COLUMN emp_age INT CHECK(emp_age>=18 AND emp_age<=60),
ADD COLUMN emp_status VARCHAR(20) NOT NULL DEFAULT 'Active' CHECK (emp_status IN('Active','Inactive','Resigned')) ,
ADD COLUMN emp_bonus DECIMAL(10,2) NOT NULL DEFAULT 0 CHECK (emp_bonus>= 0);

-- Drop column with its data
ALTER TABLE Employee DROP COLUMN emp_bonus;

-- Change te varchar value for a column, you can see below i have used not null again because if we donot then it be normall if we made it in past we will need to continue that other according to new chaged.I t happens
ALTER TABLE Employee MODIFY COLUMN emp_name VARCHAR(150) NOT NULL;

-- Alter table for the modify rename the column name
ALTER TABLE Employee CHANGE COLUMN emp_name employee_name VARCHAR(200) NOT NULL;

-- Rename the name of column
ALTER TABLE Employee
CHANGE COLUMN employee_name emp_name VARCHAR(150) NOT NULL;

--Change constrain
ALTER TABLE Employee
ADD CONSTRAINT chk_min_salary
CHECK (emp_salary >= 15000);

-- add two conditions constraint
ALTER TABLE Employee
ADD CONSTRAINT chk_experience_salary
CHECK (
    (emp_experience >= 5 AND emp_salary >= 50000)
    OR
    (emp_experience < 5 AND emp_salary >= 15000)
);

-- Practice purpose
ALTER TABLE Employee ADD CONSTRAINT chk_expeirence_time 
check (emp_experience BETWEEN 0 AND 40);

-- DROP Constraint
ALTER TABLE Employee DROP CONSTRAINT chk_expeirence_time;

-- Change Dedau;t value 
ALTER TABLE Employee
MODIFY COLUMN emp_experience INT NOT NULL DEFAULT 1;
-- There is nanother option too
ALTER TABLE Employee
ALTER COLUMN emp_experience SET DEFAULT 1;
-- DROP DEFAULT
ALTER TABLE Employee ALTER COLUMN emp_experience DROP DEFAULT;
-- Rename TABLE
ALTER TABLE Employee RENAME TO Employees;

ALTER TABLE Employees DROP CONSTRAINT chk_min_salary;

ALTER TABLE Employees ADD COLUMN emp_BOB DATE NOT NULL FIRST; -- Wrong because not null the values are already inserted will show error

ALTER TABLE Employees ADD COLUMN emp_BOB DATE FIRST; -- will work this 

ALTER TABLE Employees ADD COLUMN emp_reg_id INT AFTER emp_id; --  you can add anywhere

ALTER TABLE Employees DROP COLUMN emp_BOB;

ALTER TABLE Employees DROP COLUMN emp_BOB;