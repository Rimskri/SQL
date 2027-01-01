CREATE INDEX idx_emp_name
ON Employee(emp_name);

CREATE INDEX index_name
ON table_name(column_name);

SHOW INDEX FROM Employee;

DROP INDEX idx_emp_name ON Employee;

-- Composite Index
CREATE INDEX idx_dept_status
ON Employee(dept_id, emp_status);

CREATE INDEX idx_name ON Employee(emp_name) 
CREATE UNIQUE INDEX idx_emai ON Employee (emp_email)

-- Primary index (automatically created)
ALTER TABLE Employee ADD PRIMARY KEY(emp_id);

-- Unique index
CREATE UNIQUE INDEX idx_email ON Employee(emp_email);

-- Normal index
CREATE INDEX idx_name ON Employee(emp_name);

-- Composite index
CREATE INDEX idx_dept_status ON Employee(dept_id, emp_status);

-- Unique composite index
CREATE UNIQUE INDEX idx_dept_email ON Employee(dept_id, emp_email);4

EXPLAIN SELECT * FROM Employee
WHERE emp_name = 'Rahul'
AND emp_salary > 50000;