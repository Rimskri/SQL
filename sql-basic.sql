-- // first to start
mysql -u root

-- // show Databases
SHOW DATABASES;

-- //use
USE company_hr;

-- //Create Department TABLE
CREATE TABLE Departments(
dept_id INT PRIMARY KEY AUTO_INCREMENT,
dept_name VARCHAR(100) NOT NULL UNIQUE,
dept_location VARCHAR(100) NOT NULL
);

-- Create Employee table
CREATE TABLE Employee (
emp_id INT PRIMARY KEY AUTO_INCREMENT,
emp_name VARCHAR(100) NOT NULL,
emp_email VARCHAR(255) NOT NULL UNIQUE,
dept_id INT NOT NULL,
emp_salary DECIMAL(10,2) NOT NULL CHECK(emp_salary>=0),
emp_experience INT DEFAULT 0 CHECK (emp_experience >= 0),
emp_join_date DATE NOT NULL DEFAULT (CURRENT_DATE),
FOREIGN KEY (dept_id) REFERENCES Departments(dept_id)
);

-- Insert data into Departments Table
INSERT INTO Departments(dept_name,dept_location) VALUES ('Engineering','Bangalore');

-- MUltiple value simultaneously this is more redable

INSERT INTO Departments(dept_name,dept_location)
VALUES
('Operations','Surat'),
('Customer Support','Mumbai');

-- Withput coloumn name mention means youa re defined the order already
INSERT INTO Departments VALUES ('Finance','Pune'), ('Marketing','Bangalore'); -- This is wrong show error

INSERT INTO Departments VALUES ('Finance','Pune'); --Wrong

INSERT INTO Departments VALUES (4,'Finance','Pune'); --Correct

INSERT INTO Departments
VALUES
    (5, 'IT', 'Surat'),
    (6, 'HR', 'Mumbai'); --Corect

-- Insert Employee Table Values

INSERT INTO Employee(emp_name,emp_email,dept_id,emp_salary,emp_experience,emp_join_date)
VALUES
('Rahul','rahul@mail.com',2,55000,2,DEFAULT),
('Priya','priya@mail.com',6,40000,1,DEFAULT),
('Amit','amit@mail.com',5,75000,4,DEFAULT),
('Sneha','sneha@mail.com',4,45000,2,DEFAULT),
('Arjun','arjun@mail.com',1,75000,4,DEFAULT),
('Rimi','rimi@mail.com',2,100000,2,DEFAULT);
