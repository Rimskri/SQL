-- USing ALter in m ultipurpose

ALTER TABLE Employee
ADD COLUMN emp_age INT CHECK(emp_age>=18 AND emp_age<=60),
ADD COLUMN emp_status VARCHAR(20) NOT NULL DEFAULT 'Active' CHECK (emp_status IN('Active','Inactive','Resigned')) ,
ADD COLUMN emp_bonus DECIMAL(10,2) NOT NULL DEFAULT 0 CHECK (emp_bonus>= 0) ;